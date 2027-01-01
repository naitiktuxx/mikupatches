package com.miku.tc;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.LinearGradient;
import android.graphics.Outline;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.RadialGradient;
import android.graphics.RecordingCanvas;
import android.graphics.RectF;
import android.graphics.RenderEffect;
import android.graphics.RenderNode;
import android.graphics.Shader;
import android.os.Build;
import android.view.View;
import android.view.ViewOutlineProvider;
import android.widget.FrameLayout;

import java.lang.ref.WeakReference;

/**
 * Single-node GPU RenderEffect blur engine with explicit dirty tracking.
 *
 * Design guarantees:
 * - Only ONE blurred RenderNode ("MikuTcSharedHeavy") at 1/2 downsample.
 *   No dead second light node.
 * - Zero unconditional per-frame blur rebuilds or invalidations when idle.
 * - Always refreshes on scroll, overscroll, horizontal drag, tab switch
 *   (immediately on the new tab), data changes, and a bounded 900 ms settle
 *   window for late avatar loads.
 * - On Compose Messages tab (no RecyclerView scroll offset), refreshes only
 *   while the user is actively touching/flinging.
 * - SeamlessBlurView caches its Paint / LinearGradient shaders so onDraw()
 *   allocates zero objects per frame.
 */
final class BlurEngine {
    private static final float BLUR_RADIUS = 22.0f;
    private static final long MIN_REFRESH_NS = 16_000_000L;     // ~60 Hz cap during drags/flings
    private static final long MSG_REFRESH_NS = 24_000_000L;     // ~41 Hz while touching Messages
    private static final long MSG_ACTIVE_WINDOW_NS = 650_000_000L;
    private static final long SETTLE_WINDOW_NS = 900_000_000L;  // late avatar loads
    private static final long SETTLE_STEP_NS = 120_000_000L;

    private static volatile boolean sInBlurDraw;
    private static volatile boolean sDirty = true;
    private static volatile long sSettleUntilNs;
    private static volatile long sLastTouchNs;
    private static long sLastSnapshotNs;
    private static int sLastTab = -1;
    private static float sLastScroll;
    private static float sLastFragTx;
    private static float sLastListTy;

    private static RenderNode sSrcNode;
    private static RenderNode sHeavyNode;
    private static int sNodeW;
    private static int sNodeH;

    // Reused coordinate scratch buffers (main thread only)
    private static final int[] LOC_VIEW = new int[2];
    private static final int[] LOC_SRC = new int[2];

    private BlurEngine() {}

    static boolean isInBlurDraw() {
        return sInBlurDraw;
    }

    static void noteUserTouch() {
        sLastTouchNs = System.nanoTime();
    }

    static void markDirty(boolean extendSettleWindow) {
        sDirty = true;
        if (extendSettleWindow) {
            sSettleUntilNs = System.nanoTime() + SETTLE_WINDOW_NS;
        }
    }

    /** Rebuild GPU blur nodes after returning from background / EGL context recreation. */
    static void resetForResume() {
        sSrcNode = null;
        sHeavyNode = null;
        sNodeW = 0;
        sNodeH = 0;
        sLastSnapshotNs = 0L;
        markDirty(true);
    }

    static boolean shouldRefresh(int tab, View frag, float scrollPx, float listTy, long nowNs) {
        if (Build.VERSION.SDK_INT < 31) return false;
        if (sHeavyNode == null || !sHeavyNode.hasDisplayList() || sDirty || tab != sLastTab) return true;
        if (GestureController.sOverscrollActive) {
            return (nowNs - sLastSnapshotNs) >= MIN_REFRESH_NS;
        }
        float fragTx = frag != null ? frag.getTranslationX() : 0.0f;
        if (Math.abs(fragTx - sLastFragTx) >= 0.5f) return true;
        if (Math.abs(scrollPx - sLastScroll) >= 0.5f) return true;
        if (Math.abs(listTy - sLastListTy) >= 0.5f) return true;

        // Compose Messages scrolls internally without updating RV scroll offset
        if (tab == UiTheme.TAB_MESSAGES && (nowNs - sLastTouchNs) < MSG_ACTIVE_WINDOW_NS) {
            return (nowNs - sLastSnapshotNs) >= MSG_REFRESH_NS;
        }

        // Bounded settle window for late async avatar decodes
        if (nowNs < sSettleUntilNs && (nowNs - sLastSnapshotNs) >= SETTLE_STEP_NS) {
            return true;
        }
        return false;
    }

    static boolean refreshSnapshot(View src, int tab, float scrollPx, float listTy, boolean force) {
        return refreshSnapshot(src, null, tab, scrollPx, listTy, force);
    }

    static boolean refreshSnapshot(View src, View extraOverlay, int tab, float scrollPx, float listTy, boolean force) {
        if (Build.VERSION.SDK_INT < 31 || src == null || src.getWidth() <= 0 || src.getHeight() <= 0) {
            return false;
        }
        long now = System.nanoTime();
        if (!force && sHeavyNode != null && (now - sLastSnapshotNs) < MIN_REFRESH_NS) {
            return false;
        }
        sLastSnapshotNs = now;
        sDirty = false;
        sLastTab = tab;
        sLastScroll = scrollPx;
        sLastFragTx = src.getTranslationX();
        sLastListTy = listTy;

        int w = src.getWidth();
        int h = src.getHeight();
        int dw = Math.max(1, w / 2);
        int dh = Math.max(1, h / 2);

        sInBlurDraw = true;
        try {
            boolean resized = (sNodeW != w || sNodeH != h);
            if (resized || sSrcNode == null || sHeavyNode == null) {
                sNodeW = w;
                sNodeH = h;
                sSrcNode = new RenderNode("MikuTcSharedSrc");
                sSrcNode.setPosition(0, 0, dw, dh);
                sSrcNode.setClipToBounds(true);

                sHeavyNode = new RenderNode("MikuTcSharedHeavy");
                sHeavyNode.setPosition(0, 0, dw, dh);
                sHeavyNode.setClipToBounds(true);
                sHeavyNode.setRenderEffect(
                    RenderEffect.createBlurEffect(BLUR_RADIUS, BLUR_RADIUS, Shader.TileMode.CLAMP)
                );
            }

            RecordingCanvas rc = sSrcNode.beginRecording(dw, dh);
            try {
                rc.drawColor(UiTheme.isDark(src.getContext()) ? 0xFF000000 : 0xFFFFFFFF);
                rc.scale(dw / (float) w, dh / (float) h);
                float tx = src.getTranslationX();
                if (tx != 0.0f) {
                    rc.save();
                    rc.translate(tx, 0.0f);
                    src.draw(rc);
                    rc.restore();
                } else {
                    src.draw(rc);
                }
                if (extraOverlay != null && extraOverlay.getVisibility() == View.VISIBLE) {
                    extraOverlay.draw(rc);
                }
            } finally {
                sSrcNode.endRecording();
            }

            RecordingCanvas bc = sHeavyNode.beginRecording(dw, dh);
            try {
                bc.drawRenderNode(sSrcNode);
            } finally {
                sHeavyNode.endRecording();
            }
            return true;
        } catch (Throwable ignored) {
            return false;
        } finally {
            sInBlurDraw = false;
        }
    }

    static boolean drawBackdrop(View target, View src, Canvas canvas) {
        if (Build.VERSION.SDK_INT < 31 || !canvas.isHardwareAccelerated()) return false;
        if (sHeavyNode == null || src == null || sNodeW <= 0 || sNodeH <= 0) return false;
        try {
            float scaleX = target.getScaleX();
            float scaleY = target.getScaleY();
            if (Math.abs(scaleX) < 0.001f || Math.abs(scaleY) < 0.001f) return false;
            float px = target.getPivotX();
            float py = target.getPivotY();
            float baseX;
            float baseY;
            if (target.getParent() instanceof View) {
                View parent = (View) target.getParent();
                parent.getLocationOnScreen(LOC_VIEW);
                baseX = LOC_VIEW[0] + target.getLeft() - target.getScrollX() + target.getTranslationX();
                baseY = LOC_VIEW[1] + target.getTop() - target.getScrollY() + target.getTranslationY();
            } else {
                target.getLocationOnScreen(LOC_VIEW);
                baseX = LOC_VIEW[0] - px * (1.0f - scaleX);
                baseY = LOC_VIEW[1] - py * (1.0f - scaleY);
            }
            src.getLocationOnScreen(LOC_SRC);
            // Subtract src translationX so blur stays locked to screen coordinates during tab drags
            float dx = baseX - (LOC_SRC[0] - src.getTranslationX());
            float dy = baseY - (LOC_SRC[1] - src.getTranslationY());
            float sx = sNodeW / (float) Math.max(1, sNodeW / 2);
            float sy = sNodeH / (float) Math.max(1, sNodeH / 2);
            canvas.save();
            // Undo target's scale around its pivot so only the capsule clip changes
            if (scaleX != 1.0f || scaleY != 1.0f) {
                canvas.scale(1.0f / scaleX, 1.0f / scaleY, px, py);
            }
            canvas.translate(-dx, -dy);
            canvas.scale(sx, sy);
            canvas.drawRenderNode(sHeavyNode);
            canvas.restore();
            return true;
        } catch (Throwable ignored) {
            return false;
        }
    }

    /** Pill/circle glass container backed by the shared blurred RenderNode with thin Miku specular borders. */
    static class BackdropGlassFrame extends FrameLayout {
        private final WeakReference<View> srcRef;
        private final Paint tintPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint sheenPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint strokePaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint rimGlowPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Path clipPath = new Path();
        private final RectF rectF = new RectF();
        private final boolean isCircle;
        private float cornerPx;
        private float glassAlpha = 1.0f;
        private int shaderW = -1;
        private int shaderH = -1;
        private boolean shaderDark = true;
        private int customFillColor; // 0 = default glass tint, non-zero = tinted accent glass (e.g., dialer FAB)
        private boolean skipGlass;

        BackdropGlassFrame(Context ctx, View src, boolean isCircle, float cornerPx) {
            super(ctx);
            this.srcRef = new WeakReference<>(src);
            this.isCircle = isCircle;
            this.cornerPx = cornerPx;
            setWillNotDraw(false);
            float d = ctx.getResources().getDisplayMetrics().density;
            strokePaint.setStyle(Paint.Style.STROKE);
            strokePaint.setStrokeWidth(Math.max(1.0f, d * 0.7f));
            rimGlowPaint.setStyle(Paint.Style.STROKE);
            rimGlowPaint.setStrokeWidth(Math.max(1.0f, d * 0.85f));
            rimGlowPaint.setStrokeCap(Paint.Cap.ROUND);
            setClipToOutline(true);
            setOutlineProvider(new ViewOutlineProvider() {
                @Override
                public void getOutline(View view, Outline outline) {
                    int w = view.getWidth();
                    int h = view.getHeight();
                    if (w <= 0 || h <= 0) return;
                    float r = BackdropGlassFrame.this.isCircle ? Math.min(w, h) * 0.5f : BackdropGlassFrame.this.cornerPx;
                    outline.setRoundRect(0, 0, w, h, r);
                }
            });
        }

        void setCustomFillColor(int argb) {
            if (customFillColor != argb) {
                customFillColor = argb;
                shaderW = -1;
                invalidate();
            }
        }

        void setSkipGlass(boolean skip) {
            skipGlass = skip;
            if (skip) {
                setClipToOutline(false);
                setOutlineProvider(null);
                setClipChildren(false);
                setClipToPadding(false);
                setWillNotDraw(true);
            }
            invalidate();
        }

        void setCornerRadius(float px) {
            if (Math.abs(px - cornerPx) >= 0.5f) {
                cornerPx = px;
                invalidateOutline();
                invalidate();
            }
        }

        void setGlassAlpha(float a) {
            float clamped = Math.max(0.0f, Math.min(1.0f, a));
            if (Math.abs(clamped - glassAlpha) >= 0.01f) {
                glassAlpha = clamped;
                invalidate();
            }
        }

        private void ensureShaders(int w, int h, boolean dark) {
            if (shaderW == w && shaderH == h && shaderDark == dark) return;
            shaderW = w;
            shaderH = h;
            shaderDark = dark;
            float fw = w;
            float fh = h;
            if (customFillColor != 0) {
                int r = Color.red(customFillColor);
                int g = Color.green(customFillColor);
                int b = Color.blue(customFillColor);
                tintPaint.setShader(new LinearGradient(
                    0, 0, 0, fh,
                    new int[]{
                        Color.argb(232, Math.min(255, r + 24), Math.min(255, g + 24), Math.min(255, b + 24)),
                        Color.argb(218, r, g, b),
                        Color.argb(228, Math.max(0, r - 18), Math.max(0, g - 18), Math.max(0, b - 18))
                    },
                    new float[]{0.0f, 0.5f, 1.0f},
                    Shader.TileMode.CLAMP
                ));
                sheenPaint.setShader(new RadialGradient(
                    fw * 0.5f, fh * 0.04f, Math.max(1.0f, fh * 0.85f),
                    new int[]{0x48FFFFFF, 0x16FFFFFF, 0x00FFFFFF},
                    new float[]{0.0f, 0.45f, 1.0f},
                    Shader.TileMode.CLAMP
                ));
                strokePaint.setShader(new LinearGradient(
                    0, 0, 0, fh,
                    new int[]{0x52FFFFFF, 0x1EFFFFFF, 0x28FFFFFF},
                    new float[]{0.0f, 0.5f, 1.0f},
                    Shader.TileMode.CLAMP
                ));
                rimGlowPaint.setShader(new LinearGradient(
                    fw * 0.18f, 0, fw * 0.82f, 0,
                    new int[]{0x00FFFFFF, 0x6AFFFFFF, 0x00FFFFFF},
                    new float[]{0.0f, 0.5f, 1.0f},
                    Shader.TileMode.CLAMP
                ));
                return;
            }
            if (dark) {
                tintPaint.setShader(new LinearGradient(
                    0, 0, 0, fh,
                    new int[]{0x6C1A1A1C, 0x52121214, 0x6218181A},
                    new float[]{0.0f, 0.52f, 1.0f},
                    Shader.TileMode.CLAMP
                ));
                sheenPaint.setShader(new RadialGradient(
                    fw * 0.5f, 0.0f, Math.max(1.0f, fh * 0.95f),
                    new int[]{0x10FFFFFF, 0x04FFFFFF, 0x00000000},
                    new float[]{0.0f, 0.45f, 1.0f},
                    Shader.TileMode.CLAMP
                ));
                strokePaint.setShader(new LinearGradient(
                    0, 0, 0, fh,
                    new int[]{0x30FFFFFF, 0x0AFFFFFF, 0x1EFFFFFF},
                    new float[]{0.0f, 0.5f, 1.0f},
                    Shader.TileMode.CLAMP
                ));
                rimGlowPaint.setShader(new LinearGradient(
                    fw * 0.18f, 0, fw * 0.82f, 0,
                    new int[]{0x00FFFFFF, 0x28FFFFFF, 0x00FFFFFF},
                    new float[]{0.0f, 0.5f, 1.0f},
                    Shader.TileMode.CLAMP
                ));
            } else {
                tintPaint.setShader(new LinearGradient(
                    0, 0, 0, fh,
                    new int[]{0xAAFFFFFF, 0x86F6F6F8, 0x98FFFFFF},
                    new float[]{0.0f, 0.52f, 1.0f},
                    Shader.TileMode.CLAMP
                ));
                sheenPaint.setShader(new RadialGradient(
                    fw * 0.5f, 0.0f, Math.max(1.0f, fh * 0.95f),
                    new int[]{0x52FFFFFF, 0x14FFFFFF, 0x00FFFFFF},
                    new float[]{0.0f, 0.45f, 1.0f},
                    Shader.TileMode.CLAMP
                ));
                strokePaint.setShader(new LinearGradient(
                    0, 0, 0, fh,
                    new int[]{0xB8FFFFFF, 0x18000000, 0x20000000},
                    new float[]{0.0f, 0.5f, 1.0f},
                    Shader.TileMode.CLAMP
                ));
                rimGlowPaint.setShader(new LinearGradient(
                    fw * 0.18f, 0, fw * 0.82f, 0,
                    new int[]{0x00FFFFFF, 0xC4FFFFFF, 0x00FFFFFF},
                    new float[]{0.0f, 0.5f, 1.0f},
                    Shader.TileMode.CLAMP
                ));
            }
        }

        @Override
        protected void onDraw(Canvas canvas) {
            if (skipGlass) return;
            int w = getWidth();
            int h = getHeight();
            if (w <= 0 || h <= 0) return;
            boolean dark = UiTheme.isDark(getContext());
            ensureShaders(w, h, dark);
            View src = srcRef.get();
            float r = isCircle ? Math.min(w, h) * 0.5f : cornerPx;
            rectF.set(0, 0, w, h);
            clipPath.reset();
            clipPath.addRoundRect(rectF, r, r, Path.Direction.CW);

            canvas.save();
            canvas.clipPath(clipPath);
            boolean drewBlur = glassAlpha > 0.02f && drawBackdrop(this, src, canvas);
            int tintAlpha = drewBlur ? Math.round(255 * glassAlpha) : Math.round(255 * Math.min(1.0f, glassAlpha * 1.25f));
            tintPaint.setAlpha(tintAlpha);
            canvas.drawRect(rectF, tintPaint);
            sheenPaint.setAlpha(Math.round(255 * glassAlpha));
            canvas.drawRect(rectF, sheenPaint);
            canvas.restore();

            float half = strokePaint.getStrokeWidth() * 0.5f;
            rectF.set(half, half, w - half, h - half);
            strokePaint.setAlpha(Math.round(255 * glassAlpha));
            float sr = Math.max(0.0f, r - half);
            canvas.drawRoundRect(rectF, sr, sr, strokePaint);

            // Thin Miku top-edge specular catchlight
            if (glassAlpha > 0.1f) {
                canvas.save();
                canvas.clipPath(clipPath);
                float gy = Math.max(1.0f, half);
                rimGlowPaint.setAlpha(Math.round(255 * glassAlpha));
                canvas.drawLine(w * (isCircle ? 0.24f : 0.16f), gy, w * (isCircle ? 0.76f : 0.84f), gy, rimGlowPaint);
                canvas.restore();
            }
        }
    }

    /** Edge-feathered top/bottom blur backdrop behind header and dock. */
    static class SeamlessBlurView extends View {
        private final WeakReference<View> srcRef;
        private final boolean isTop;
        private final Paint scrimPaint = new Paint();
        private final Paint maskPaint = new Paint();
        private int visibleHeight = -1;
        private int cachedH = -1;
        private boolean cachedDark;

        SeamlessBlurView(Context ctx, View src, boolean isTop) {
            super(ctx);
            this.srcRef = new WeakReference<>(src);
            this.isTop = isTop;
            maskPaint.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.DST_IN));
            setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO);
        }

        void setVisibleHeight(int h) {
            if (visibleHeight != h) {
                visibleHeight = h;
                cachedH = -1;
                invalidate();
            }
        }

        private void ensureShaders(int h, boolean dark) {
            if (cachedH == h && cachedDark == dark) return;
            cachedH = h;
            cachedDark = dark;
            int bg = dark ? 0x000000 : 0xFFFFFF;
            if (isTop) {
                scrimPaint.setShader(new LinearGradient(
                    0, 0, 0, h,
                    dark
                        ? new int[]{0x6E000000, 0x36000000, 0x00000000}
                        : new int[]{0x7AFFFFFF, 0x3CFFFFFF, 0x00FFFFFF},
                    new float[]{0.0f, 0.58f, 1.0f},
                    Shader.TileMode.CLAMP
                ));
                maskPaint.setShader(new LinearGradient(
                    0, 0, 0, h,
                    new int[]{0xFF000000, 0xEC000000, 0x00000000},
                    new float[]{0.0f, 0.72f, 1.0f},
                    Shader.TileMode.CLAMP
                ));
            } else {
                scrimPaint.setShader(new LinearGradient(
                    0, 0, 0, h,
                    new int[]{0x00000000 | bg, 0x58000000 | bg, 0xA4000000 | bg},
                    new float[]{0.0f, 0.45f, 1.0f},
                    Shader.TileMode.CLAMP
                ));
                maskPaint.setShader(new LinearGradient(
                    0, 0, 0, h,
                    new int[]{0x00000000, 0xE6000000, 0xFF000000},
                    new float[]{0.0f, 0.38f, 1.0f},
                    Shader.TileMode.CLAMP
                ));
            }
        }

        @Override
        protected void onDraw(Canvas canvas) {
            int w = getWidth();
            int fullH = getHeight();
            int h = (isTop && visibleHeight > 0) ? Math.min(fullH, visibleHeight) : fullH;
            if (w <= 0 || h <= 0) return;

            boolean dark = UiTheme.isDark(getContext());
            ensureShaders(h, dark);
            View src = srcRef.get();

            if (Build.VERSION.SDK_INT >= 31 && canvas.isHardwareAccelerated() && sHeavyNode != null) {
                int save = canvas.saveLayer(0, 0, w, h, null);
                drawBackdrop(this, src, canvas);
                canvas.drawRect(0, 0, w, h, scrimPaint);
                canvas.drawRect(0, 0, w, h, maskPaint);
                canvas.restoreToCount(save);
            } else {
                canvas.drawRect(0, 0, w, h, scrimPaint);
            }
        }
    }
}
