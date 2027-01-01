package com.miku.tc;

import android.content.Context;
import android.graphics.BlendMode;
import android.graphics.BlendModeColorFilter;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.LinearGradient;
import android.graphics.Outline;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PixelFormat;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.RadialGradient;
import android.graphics.RecordingCanvas;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.RenderEffect;
import android.graphics.RenderNode;
import android.graphics.Shader;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.util.TypedValue;
import android.view.Choreographer;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewOutlineProvider;
import android.widget.FrameLayout;

import java.lang.ref.WeakReference;

/**
 * Shared GPU RenderEffect blur engine with per-surface Stock ColorOS material layers.
 * Uses only standard Android APIs (no Oplus hidden APIs, no copied shaders/classes):
 * - Single shared source RenderNode ("MikuTcSharedSrc") recorded once per dirty frame at 1/2 scale.
 * - Per-surface RenderEffect nodes (default, dock, segment, popup) drawing the shared source node.
 * - Screen-locked drawBackdrop() undoes target view scale/pivot so only the smooth clip moves.
 */
final class BlurEngine {
    static final int SURFACE_DEFAULT = 0;
    static final int SURFACE_DOCK = 1;
    static final int SURFACE_SEGMENT = 2;
    static final int SURFACE_POPUP = 3;
    static final int SURFACE_TOP_BTN = 4;

    private static final float BLUR_RADIUS = 22.0f;
    // Stock blur radii (downsampled by 0.5x to match full-res RenderNode blur sigma)
    private static final float DOCK_BLUR_RADIUS_FULL = 25.0f;
    private static final float SEGMENT_BLUR_RADIUS_FULL = 25.0f;
    private static final float TOP_BTN_BLUR_RADIUS_FULL = 20.0f;
    private static final float POPUP_BLUR_RADIUS_STOCK_PX = 160.0f;
    private static final float STOCK_DENSITY = 3.5f;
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
    private static boolean sLastDark = true;

    private static RenderNode sSrcNode;
    private static RenderNode sHeavyNode;
    private static RenderNode sDockNode;
    private static RenderNode sSegmentNode;
    private static RenderNode sTopBtnNode;
    private static RenderNode sPopupNode;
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
        sDockNode = null;
        sSegmentNode = null;
        sPopupNode = null;
        sNodeW = 0;
        sNodeH = 0;
        sLastSnapshotNs = 0L;
        markDirty(true);
    }

    private static RenderEffect buildDualTintBlur(float radiusPx, int color1, BlendMode mode1, int color2, BlendMode mode2) {
        float r = Math.max(0.5f, radiusPx);
        RenderEffect blur = RenderEffect.createBlurEffect(r, r, Shader.TileMode.CLAMP);
        RenderEffect l1 = RenderEffect.createColorFilterEffect(new BlendModeColorFilter(color1, mode1), blur);
        return RenderEffect.createColorFilterEffect(new BlendModeColorFilter(color2, mode2), l1);
    }

    private static float popupBlurRadiusHalfRes(Context ctx) {
        float d = ctx != null ? ctx.getResources().getDisplayMetrics().density : STOCK_DENSITY;
        float full = (POPUP_BLUR_RADIUS_STOCK_PX / STOCK_DENSITY) * d;
        return Math.min(80.0f, Math.max(12.0f, full * 0.5f));
    }

    private static RenderNode makeSurfaceNode(String name, int dw, int dh, RenderEffect effect) {
        RenderNode n = new RenderNode(name);
        n.setPosition(0, 0, dw, dh);
        n.setClipToBounds(true);
        n.setRenderEffect(effect);
        return n;
    }

    private static void recordChildNode(RenderNode dst, RenderNode src, int dw, int dh) {
        RecordingCanvas bc = dst.beginRecording(dw, dh);
        try {
            bc.drawRenderNode(src);
        } finally {
            dst.endRecording();
        }
    }

    /** Clean-room continuous smooth squircle path using cubic Bezier shoulders. */
    static void buildSmoothRoundRect(Path out, float w, float h, float radius) {
        out.rewind();
        if (w <= 0.0f || h <= 0.0f) return;
        float maxR = Math.min(w, h) * 0.5f;
        float r = Math.max(0.0f, Math.min(radius, maxR));
        if (r <= 0.5f) {
            out.addRect(0.0f, 0.0f, w, h, Path.Direction.CW);
            return;
        }
        // Full capsule: circular ends with slight G2 shoulder smoothing
        if (r >= maxR - 0.5f) {
            out.addRoundRect(0.0f, 0.0f, w, h, r, r, Path.Direction.CW);
            return;
        }
        // Superellipse-inspired cubic Bezier corners (smoother curvature transition than circular arcs)
        float p = Math.min(r * 1.38f, maxR);
        float c = r * 0.28f;
        out.moveTo(p, 0.0f);
        out.lineTo(w - p, 0.0f);
        out.cubicTo(w - c, 0.0f, w, c, w, p);
        out.lineTo(w, h - p);
        out.cubicTo(w, h - c, w - c, h, w - p, h);
        out.lineTo(p, h);
        out.cubicTo(c, h, 0.0f, h - c, 0.0f, h - p);
        out.lineTo(0.0f, p);
        out.cubicTo(0.0f, c, c, 0.0f, p, 0.0f);
        out.close();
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

        Context ctx = src.getContext();
        boolean dark = UiTheme.isDark(ctx);
        int w = src.getWidth();
        int h = src.getHeight();
        int dw = Math.max(1, w / 2);
        int dh = Math.max(1, h / 2);

        sInBlurDraw = true;
        try {
            boolean rebuild = (sNodeW != w || sNodeH != h || sLastDark != dark || sSrcNode == null || sHeavyNode == null);
            if (rebuild) {
                sNodeW = w;
                sNodeH = h;
                sLastDark = dark;
                sSrcNode = new RenderNode("MikuTcSharedSrc");
                sSrcNode.setPosition(0, 0, dw, dh);
                sSrcNode.setClipToBounds(true);

                sHeavyNode = makeSurfaceNode("MikuTcSharedHeavy", dw, dh,
                        RenderEffect.createBlurEffect(BLUR_RADIUS, BLUR_RADIUS, Shader.TileMode.CLAMP));

                // Stock dock: TYPE_FRAMEWORK_BOTTOM_BAR (blur 25, layer1 + layer2)
                sDockNode = makeSurfaceNode("MikuTcDockBlur", dw, dh,
                        dark
                                ? buildDualTintBlur(DOCK_BLUR_RADIUS_FULL * 0.5f, 0x80666666, BlendMode.OVERLAY, 0xB3262626, BlendMode.LUMINOSITY)
                                : buildDualTintBlur(DOCK_BLUR_RADIUS_FULL * 0.5f, 0xB3666666, BlendMode.COLOR_DODGE, 0x99F5F5F5, BlendMode.LUMINOSITY));

                // Stock segment: TYPE_CONTENT_SEGMENT_BUTTON (blur 25, layer1 + layer2)
                sSegmentNode = makeSurfaceNode("MikuTcSegmentBlur", dw, dh,
                        dark
                                ? buildDualTintBlur(SEGMENT_BLUR_RADIUS_FULL * 0.5f, 0x7F7F7F7F, BlendMode.OVERLAY, 0x99262626, BlendMode.LUMINOSITY)
                                : buildDualTintBlur(SEGMENT_BLUR_RADIUS_FULL * 0.5f, 0x7F333333, BlendMode.COLOR_DODGE, 0x99EFEFEF, BlendMode.LUMINOSITY));

                // Stock top header circular buttons (Search / More): TYPE_FRAMEWORK_TOP_BAR_BLUR (blur 20, #CC262626 SRC_OVER -> #B37F7F7F OVERLAY)
                sTopBtnNode = makeSurfaceNode("MikuTcTopBtnBlur", dw, dh,
                        dark
                                ? buildDualTintBlur(TOP_BTN_BLUR_RADIUS_FULL * 0.5f, 0xCC262626, BlendMode.SRC_OVER, 0xB37F7F7F, BlendMode.OVERLAY)
                                : buildDualTintBlur(TOP_BTN_BLUR_RADIUS_FULL * 0.5f, 0x66333333, BlendMode.COLOR_DODGE, 0x99F5F5F5, BlendMode.LUMINOSITY));

                // Stock popup: RoundFrameLayout HDR dark (#50262626 SRC_OVER -> #990F0F0F LUMINOSITY => ~#0D0D0D obsidian glass)
                float popupR = popupBlurRadiusHalfRes(ctx);
                sPopupNode = makeSurfaceNode("MikuTcPopupBlur", dw, dh,
                        dark
                                ? buildDualTintBlur(popupR, 0x50262626, BlendMode.SRC_OVER, 0x990F0F0F, BlendMode.LUMINOSITY)
                                : buildDualTintBlur(popupR, 0x99CDCDCD, BlendMode.SRC_OVER, 0xBFEEEEEE, BlendMode.LUMINOSITY));
            }

            RecordingCanvas rc = sSrcNode.beginRecording(dw, dh);
            try {
                rc.drawColor(dark ? 0xFF000000 : 0xFFFFFFFF);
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

            recordChildNode(sHeavyNode, sSrcNode, dw, dh);
            recordChildNode(sDockNode, sSrcNode, dw, dh);
            if (tab == UiTheme.TAB_CALLS || tab == UiTheme.TAB_CONTACTS) {
                recordChildNode(sTopBtnNode, sSrcNode, dw, dh);
            }
            if (tab == UiTheme.TAB_CALLS) {
                recordChildNode(sSegmentNode, sSrcNode, dw, dh);
            }
            if (force || GlassPopupMenu.isShowing()) {
                recordChildNode(sPopupNode, sSrcNode, dw, dh);
            }
            return true;
        } catch (Throwable ignored) {
            return false;
        } finally {
            sInBlurDraw = false;
        }
    }

    static boolean drawBackdrop(View target, View src, Canvas canvas) {
        return drawBackdrop(target, src, canvas, SURFACE_DEFAULT);
    }

    static boolean drawBackdrop(View target, View src, Canvas canvas, int surface) {
        if (Build.VERSION.SDK_INT < 31 || !canvas.isHardwareAccelerated()) return false;
        RenderNode node = sHeavyNode;
        if (surface == SURFACE_DOCK && sDockNode != null) node = sDockNode;
        else if (surface == SURFACE_SEGMENT && sSegmentNode != null) node = sSegmentNode;
        else if (surface == SURFACE_TOP_BTN && sTopBtnNode != null) node = sTopBtnNode;
        else if (surface == SURFACE_POPUP && sPopupNode != null) node = sPopupNode;
        if (node == null || !node.hasDisplayList() || src == null || sNodeW <= 0 || sNodeH <= 0) return false;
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
            // Undo target's scale around its pivot so only the smooth capsule/card clip changes
            if (scaleX != 1.0f || scaleY != 1.0f) {
                canvas.scale(1.0f / scaleX, 1.0f / scaleY, px, py);
            }
            canvas.translate(-dx, -dy);
            canvas.scale(sx, sy);
            canvas.drawRenderNode(node);
            canvas.restore();
            return true;
        } catch (Throwable ignored) {
            return false;
        }
    }

    /** Clean-room surface spotlight drawable (used for popup TYPE_TRANSLUCENT_LARGE_1). */
    static final class SurfaceSpotlightDrawable extends Drawable implements Choreographer.FrameCallback {
        private final boolean additive;
        private final float endIntensityDark;
        private final float endIntensityLight;
        private final float startRadiusPx;
        private final float endRadiusPx;
        private final Context ctx;
        private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Path clip = new Path();
        private float cornerRadius;
        private float x, y, progress, vel, target;
        private boolean extinguishing, running;
        private long lastNs;

        SurfaceSpotlightDrawable(Context ctx, boolean additive, float endIntensityDark, float endIntensityLight,
                                 float startRadiusPx, float endRadiusPx, float cornerRadius) {
            this.ctx = ctx;
            this.additive = additive;
            this.endIntensityDark = endIntensityDark;
            this.endIntensityLight = endIntensityLight;
            this.startRadiusPx = startRadiusPx;
            this.endRadiusPx = endRadiusPx;
            this.cornerRadius = cornerRadius;
        }

        void setCornerRadius(float r) {
            this.cornerRadius = r;
        }

        void handleTouch(MotionEvent e) {
            int a = e.getActionMasked();
            if (a == MotionEvent.ACTION_DOWN) {
                x = e.getX();
                y = e.getY();
                extinguishing = false;
                animateTo(1.0f);
            } else if (a == MotionEvent.ACTION_MOVE) {
                x = e.getX();
                y = e.getY();
                invalidateSelf();
            } else if (a == MotionEvent.ACTION_UP || a == MotionEvent.ACTION_CANCEL) {
                extinguishing = true;
                animateTo(0.0f);
            }
        }

        void setActivePoint(float localX, float localY, boolean active) {
            if (active) {
                x = localX;
                y = localY;
                extinguishing = false;
                if (target < 1.0f) {
                    animateTo(1.0f);
                } else {
                    invalidateSelf();
                }
            } else if (target > 0.0f || progress > 0.005f) {
                extinguishing = true;
                animateTo(0.0f);
            }
        }

        private void animateTo(float t) {
            target = t;
            if (!running) {
                running = true;
                lastNs = 0L;
                Choreographer.getInstance().postFrameCallback(this);
            }
        }

        @Override
        public void doFrame(long now) {
            float resp = extinguishing ? 0.40f : 0.15f;
            double w = (2.0 * Math.PI) / resp;
            float k = (float) (w * w);
            float c = 2.0f * (float) Math.sqrt(k);
            float left = lastNs == 0L ? 1.0f / 60.0f : Math.min((now - lastNs) / 1e9f, 0.032f);
            lastNs = now;
            for (; left > 0.0f; left -= 0.004f) {
                float h = Math.min(left, 0.004f);
                vel += (k * (target - progress) - c * vel) * h;
                progress += vel * h;
            }
            if (Math.abs(target - progress) < 0.002f && Math.abs(vel) < 0.05f) {
                progress = target;
                vel = 0.0f;
                running = false;
            } else {
                Choreographer.getInstance().postFrameCallback(this);
            }
            invalidateSelf();
        }

        @Override
        public void draw(Canvas canvas) {
            float p = Math.max(0.0f, Math.min(1.0f, progress));
            if (p <= 0.005f) return;
            Rect b = getBounds();
            if (b.isEmpty()) return;
            boolean dark = UiTheme.isDark(ctx);
            float intensity = (dark ? endIntensityDark : endIntensityLight) * p;
            int alpha = Math.min(255, Math.round(255.0f * intensity));
            if (alpha <= 0) return;
            float r = startRadiusPx + (endRadiusPx - startRadiusPx) * p;
            if (extinguishing) r += (endRadiusPx * 2.0f) * (1.0f - p);
            float edgeA = 0.0f;
            paint.setShader(new RadialGradient(
                    x, y, Math.max(1.0f, r),
                    new int[]{
                            Color.argb(alpha, 255, 255, 255),
                            Color.argb(Math.round(alpha * 0.84f), 255, 255, 255),
                            Color.argb(Math.round(alpha * 0.50f), 255, 255, 255),
                            Color.argb(Math.round(alpha * 0.16f), 255, 255, 255),
                            Color.argb(Math.round(edgeA), 255, 255, 255)
                    },
                    new float[]{0.0f, 0.25f, 0.50f, 0.75f, 1.0f},
                    Shader.TileMode.CLAMP
            ));
            if (Build.VERSION.SDK_INT >= 29) {
                paint.setBlendMode(additive && dark ? BlendMode.PLUS : BlendMode.OVERLAY);
            }
            buildSmoothRoundRect(clip, b.width(), b.height(), cornerRadius);
            canvas.save();
            canvas.clipPath(clip);
            canvas.drawRect(b, paint);
            canvas.restore();
        }

        @Override public void setAlpha(int a) {}
        @Override public void setColorFilter(android.graphics.ColorFilter f) {}
        @Override public int getOpacity() { return PixelFormat.TRANSLUCENT; }
    }

    /** Pill/circle/card glass container backed by the shared blurred RenderNode with stock surface recipes. */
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
        private int customFillColor;
        private boolean skipGlass;
        private int surface = SURFACE_DEFAULT;
        private SurfaceSpotlightDrawable spotlight;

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
                    if (Build.VERSION.SDK_INT >= 30 && !BackdropGlassFrame.this.isCircle
                            && r < Math.min(w, h) * 0.5f - 0.5f) {
                        Path p = new Path();
                        buildSmoothRoundRect(p, w, h, r);
                        outline.setPath(p);
                    } else {
                        outline.setRoundRect(0, 0, w, h, r);
                    }
                }
            });
        }

        void setSurface(int surface) {
            if (this.surface != surface) {
                this.surface = surface;
                shaderW = -1;
                applySurfaceShadow();
                invalidate();
            }
        }

        void setSpotlight(SurfaceSpotlightDrawable spot) {
            if (this.spotlight != null) {
                getOverlay().remove(this.spotlight);
            }
            this.spotlight = spot;
            if (spot != null) {
                getOverlay().add(spot);
            }
        }

        SurfaceSpotlightDrawable getSpotlight() {
            return spotlight;
        }

        @Override
        public boolean dispatchTouchEvent(MotionEvent ev) {
            if (spotlight != null && ev != null) {
                spotlight.setBounds(0, 0, getWidth(), getHeight());
                spotlight.handleTouch(ev);
            }
            return super.dispatchTouchEvent(ev);
        }

        private void applySurfaceShadow() {
            if (Build.VERSION.SDK_INT < 28 || skipGlass) return;
            boolean dark = UiTheme.isDark(getContext());
            if (surface == SURFACE_DOCK) {
                // coui_bottom_floating_navigation_bar_menu_shadow_color = #8A000000
                setOutlineAmbientShadowColor(0x8A000000);
                setOutlineSpotShadowColor(0x8A000000);
            } else if (surface == SURFACE_SEGMENT) {
                // coui_segment_button_shadow_color
                int sc = dark ? 0x14000000 : 0x0D000000;
                setOutlineAmbientShadowColor(sc);
                setOutlineSpotShadowColor(sc);
            } else if (surface == SURFACE_POPUP) {
                // coui_popup_outline_spot_shadow_color
                setOutlineAmbientShadowColor(dark ? 0x44000000 : 0x26000000);
                setOutlineSpotShadowColor(dark ? 0x88AAAAAA : 0x80000000);
            }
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

        private float dp(float dpVal) {
            return TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_DIP, dpVal, getResources().getDisplayMetrics());
        }

        private void ensureShaders(int w, int h, boolean dark) {
            if (shaderW == w && shaderH == h && shaderDark == dark) return;
            shaderW = w;
            shaderH = h;
            shaderDark = dark;
            applySurfaceShadow();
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
            if (surface == SURFACE_DOCK) {
                // TYPE_FRAMEWORK_CAPSULE_3 edge (soft bevel-like gradient stroke, width scaled for crispness)
                strokePaint.setStrokeWidth(Math.max(1.5f, dp(1.25f)));
                int topA = Math.round(255 * (dark ? 0.30f : 0.25f));
                int midA = Math.round(255 * (dark ? 0.08f : 0.06f));
                int botA = Math.round(255 * (dark ? 0.24f : 0.18f));
                strokePaint.setShader(new LinearGradient(
                    0, 0, 0, fh,
                    new int[]{
                        Color.argb(topA, 255, 255, 255),
                        Color.argb(midA, 255, 255, 255),
                        Color.argb(botA, 255, 255, 255)
                    },
                    new float[]{0.03f, 0.50f, 1.0f},
                    Shader.TileMode.CLAMP
                ));
                // Subtle outer-rim catchlight approximating native 2.5dp fadeIn=0.03/fadeOut=1.0
                rimGlowPaint.setStrokeWidth(Math.max(1.0f, dp(1.0f)));
                rimGlowPaint.setShader(new LinearGradient(
                    fw * 0.12f, 0, fw * 0.88f, 0,
                    new int[]{0x00FFFFFF, dark ? 0x52FFFFFF : 0x70FFFFFF, 0x00FFFFFF},
                    new float[]{0.0f, 0.5f, 1.0f},
                    Shader.TileMode.CLAMP
                ));
                // Fallback fill if RenderEffect unavailable
                tintPaint.setShader(null);
                tintPaint.setColor(dark ? 0xFF1E1E1E : 0xFFFAFAFA);
                sheenPaint.setShader(null);
                sheenPaint.setColor(0);
                return;
            }
            if (surface == SURFACE_SEGMENT) {
                // Stock segment pill has NO border/stroke and matches #1F1F1F dark / #EFEFEF light over blur
                tintPaint.setShader(null);
                tintPaint.setColor(dark ? 0x0AFFFFFF : 0x0F000000);
                sheenPaint.setShader(null);
                sheenPaint.setColor(0);
                strokePaint.setShader(null);
                strokePaint.setColor(0);
                rimGlowPaint.setShader(null);
                rimGlowPaint.setColor(0);
                return;
            }
            if (surface == SURFACE_TOP_BTN) {
                // Fallback fill if RenderEffect unavailable (#202020 dark / #F5F5F5 light)
                tintPaint.setShader(null);
                tintPaint.setColor(dark ? 0xFF202020 : 0xFFF5F5F5);
                sheenPaint.setShader(null);
                sheenPaint.setColor(0);
                // Stock FRAMEWORK_CIRCLE_PARAMS_1_DARK/LIGHT: soft gradient rim, no harsh white catchlight line
                strokePaint.setStrokeWidth(Math.max(1.2f, dp(0.75f)));
                int topA = Math.round(255 * (dark ? 0.18f : 0.14f));
                int midA = Math.round(255 * (dark ? 0.05f : 0.04f));
                int botA = Math.round(255 * (dark ? 0.09f : 0.08f));
                strokePaint.setShader(new LinearGradient(
                    0, 0, 0, fh,
                    new int[]{
                        Color.argb(topA, 255, 255, 255),
                        Color.argb(midA, 255, 255, 255),
                        Color.argb(botA, 255, 255, 255)
                    },
                    new float[]{0.0f, 0.5f, 1.0f},
                    Shader.TileMode.CLAMP
                ));
                rimGlowPaint.setShader(null);
                rimGlowPaint.setColor(0);
                return;
            }
            if (surface == SURFACE_POPUP) {
                // Fallback fill matching stock HDR popup (#0F0F0F dark / #FFFFFF light)
                tintPaint.setShader(null);
                tintPaint.setColor(dark ? 0xFF0F0F0F : 0xFFFFFFFF);
                sheenPaint.setShader(null);
                sheenPaint.setColor(0);
                // Crisp subtle hairline edge (#2E2E2E over #0F0F0F in dark mode)
                strokePaint.setStrokeWidth(Math.max(1.2f, dp(0.9f)));
                int topA = Math.round(255 * (dark ? 0.16f : 0.45f));
                int midA = Math.round(255 * (dark ? 0.10f : 0.16f));
                int botA = Math.round(255 * (dark ? 0.08f : 0.20f));
                strokePaint.setShader(new LinearGradient(
                    0, 0, 0, fh,
                    new int[]{
                        Color.argb(topA, 255, 255, 255),
                        Color.argb(midA, 255, 255, 255),
                        Color.argb(botA, 255, 255, 255)
                    },
                    new float[]{0.0f, 0.45f, 1.0f},
                    Shader.TileMode.CLAMP
                ));
                rimGlowPaint.setShader(null);
                rimGlowPaint.setColor(0);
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
            buildSmoothRoundRect(clipPath, w, h, r);

            canvas.save();
            canvas.clipPath(clipPath);
            boolean drewBlur = glassAlpha > 0.02f && drawBackdrop(this, src, canvas, surface);
            if (surface == SURFACE_DOCK || surface == SURFACE_TOP_BTN || surface == SURFACE_POPUP) {
                // Both tint layers are already inside the RenderEffect chain when drewBlur is true
                if (!drewBlur) {
                    tintPaint.setAlpha(Math.round(255 * glassAlpha));
                    canvas.drawRect(rectF, tintPaint);
                }
            } else if (surface == SURFACE_SEGMENT) {
                // Calibrate over sSegmentNode so dark matches stock #1F1F1F (zero border)
                if (!drewBlur) {
                    tintPaint.setColor(dark ? 0xFF1F1F1F : 0xFFEFEFEF);
                    tintPaint.setAlpha(Math.round(255 * glassAlpha));
                } else {
                    tintPaint.setColor(dark ? 0x0AFFFFFF : 0x0F000000);
                    tintPaint.setAlpha(Math.round(Color.alpha(dark ? 0x0AFFFFFF : 0x0F000000) * glassAlpha));
                }
                canvas.drawRect(rectF, tintPaint);
            } else {
                int tintAlpha = drewBlur ? Math.round(255 * glassAlpha) : Math.round(255 * Math.min(1.0f, glassAlpha * 1.25f));
                tintPaint.setAlpha(tintAlpha);
                canvas.drawRect(rectF, tintPaint);
                sheenPaint.setAlpha(Math.round(255 * glassAlpha));
                canvas.drawRect(rectF, sheenPaint);
            }
            canvas.restore();

            if (surface == SURFACE_SEGMENT) {
                return; // Stock All/Missed pill has no outer stroke or rim catchlight
            }

            float half = strokePaint.getStrokeWidth() * 0.5f;
            strokePaint.setAlpha(Math.round(255 * glassAlpha));
            if (surface != SURFACE_DEFAULT && !isCircle && r < Math.min(w, h) * 0.5f - 0.5f) {
                canvas.save();
                canvas.translate(half, half);
                buildSmoothRoundRect(clipPath, w - half * 2.0f, h - half * 2.0f, Math.max(0.0f, r - half));
                canvas.drawPath(clipPath, strokePaint);
                canvas.restore();
                buildSmoothRoundRect(clipPath, w, h, r);
            } else {
                rectF.set(half, half, w - half, h - half);
                float sr = Math.max(0.0f, r - half);
                canvas.drawRoundRect(rectF, sr, sr, strokePaint);
            }

            // Thin top-edge specular catchlight (skipped when rimGlowPaint has no shader)
            if (glassAlpha > 0.1f && rimGlowPaint.getShader() != null) {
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
