package com.miku.tc;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorFilter;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PixelFormat;
import android.graphics.RadialGradient;
import android.graphics.Rect;
import android.graphics.Shader;
import android.util.TypedValue;
import android.graphics.drawable.Drawable;
import android.view.Choreographer;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.PathInterpolator;
import java.lang.ref.WeakReference;
import java.util.ArrayList;

/**
 * Clean-room ColorOS-matched touch motion physics using only standard Android APIs.
 * Implements hyperbolic rubber-band translation, area-conserving deformation,
 * opposite-edge auto anchoring, area/aspect-ratio press shrink composed with deform,
 * response/bounce springs, dead zone, and velocity-weighted release bounce.
 */
public final class ColorOsPhysics {
    // Common parameters (CommonParamsExtKt)
    public static final float DEAD_ZONE_PX = 5.0f;
    public static final float MAX_DEFORM_SCALE_BASE = 1.20f;
    public static final int DEFORM_K1 = 350000;
    public static final int DEFORM_K2 = 15;
    public static final int DEFORM_K_MIN_AREA_PX = 38416;
    public static final float DEFORM_K_MIN_SCALE = 1.03f;
    public static final float PRESS_MIN_VIS = 0.001f;
    public static final float PRESS_HANDUP_MIN_VIS = 1e-4f;
    public static final float DEFORM_MIN_VIS = 5e-4f;
    public static final float RUBBER_MIN_VIS = 0.5f;

    // Tier parameters (TouchMotionTierParamsExtKt)
    public static final float MAX_STRETCH_DP = 28.0f;
    public static final float RUBBER_CURVE_RATIO = 0.05f;
    public static final float MAX_DEFORM_RUBBER_DP = 150.0f;
    public static final float DEFORM_CURVE_RATIO = 0.55f;
    public static final float DRAG_BOUNCE = 0.15f;
    public static final float DRAG_RESPONSE = 0.15f;
    public static final float HANDUP_SMALL_RESPONSE = 0.42f;
    public static final float HANDUP_LARGE_RESPONSE = 0.45f;
    public static final float RELEASE_DAMPING = 0.50f;
    public static final float HANDUP_SMALL_REF_WIDTH_DP = 56.0f;
    public static final float HANDUP_LARGE_REF_WIDTH_DP = 100.0f;
    private static final float ANCHOR_SMOOTH_PX = 48.0f;
    private static final PathInterpolator HANDUP_AREA_BEZIER =
            new PathInterpolator(0.55026454f, 0.0f, 0.8915344f, 0.18783069f);

    // Press parameters (PressParamsExtKt; release damping pinned to 0.50)
    public static final float JELLY_DOWN_BOUNCE = 0.0f;
    public static final float JELLY_DOWN_RESPONSE = 0.25f;
    public static final float JELLY_UP_RESPONSE = 0.50f;
    public static final float CANDY_DOWN_BOUNCE = 0.0f;
    public static final float CANDY_DOWN_RESPONSE = 0.30f;
    public static final float CANDY_UP_RESPONSE = 0.50f;
    public static final float PRESS_MIN_AREA_WIDTH_DP = 20.0f;
    public static final float PRESS_MAX_AREA_WIDTH_DP = 150.0f;
    public static final float PRESS_MIN_SCALE = 0.85f;
    public static final float PRESS_MAX_SCALE = 0.97f;
    public static final float PRESS_AR_THRESHOLD = 2.0f;
    public static final float PRESS_AR_EXTREME = 30.0f;
    public static final float PRESS_AR_BASE_SCALE = 0.90f;
    public static final float PRESS_AR_EXTREME_SCALE = 0.95f;

    // Spotlight springs (COUISpotLightEffect)
    public static final float GLOW_IN_RESPONSE = 0.15f;
    public static final float GLOW_IN_BOUNCE = 0.0f;
    public static final float GLOW_OUT_RESPONSE = 0.40f;
    public static final float GLOW_OUT_BOUNCE = 0.0f;
    public static final float GLOW_FOLLOW_RESPONSE = 0.35f;
    public static final float GLOW_FOLLOW_BOUNCE = 0.15f;
    // Temporary Stage 1 light parameters (refined with full surface materials in Stage 2)
    private static final int LIGHT_MAX_ALPHA = 38; // ~0.15 * 255
    private static final float LIGHT_END_RADIUS_PX = 500.0f;

    // Merge spring (for dialer open/close; tuned in Stage 3)
    public static final float MERGE_K = 500.0f, MERGE_D = 0.68f;

    private static WeakReference<ColorOsPhysics> current = new WeakReference<>(null);

    private final ViewGroup dock;
    private final View fab;
    private final View fabTouch;
    private final Light light = new Light();
    private final ArrayList<View> items = new ArrayList<>();
    private final TouchMotionController dockMotion;
    private final TouchMotionController fabMotion;
    private final Spring glow, glowX, glowY, merge;
    private final int[] dockLoc = new int[2];
    private float travel;
    private boolean lightExtinguishing;

    public static void attach(ViewGroup dock, View fabContainer) {
        attach(dock, fabContainer, fabContainer);
    }

    public static void attach(ViewGroup dock, View fabContainer, View fabTouchTarget) {
        current = new WeakReference<>(new ColorOsPhysics(dock, fabContainer, fabTouchTarget));
    }

    /** true when the dialer sheet opens, false when it closes. */
    public static void setMerged(boolean merged) {
        ColorOsPhysics p = current.get();
        if (p != null) p.merge(merged);
    }

    private static float dpToPx(Context ctx, float dp) {
        return TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_DIP, dp, ctx.getResources().getDisplayMetrics());
    }

    public static float responseToStiffness(float response) {
        float r = response <= 0.001f ? 1.0f : response;
        double w = (2.0 * Math.PI) / r;
        return (float) (w * w);
    }

    public static float bounceToDamping(float bounce) {
        return Math.max(0.05f, 1.0f - bounce);
    }

    /** Hyperbolic rubber-band curve matching stock TouchMotionRubberBand.apply. */
    public static float rubberBand(float drag, float ratio, float maxDist) {
        if (maxDist <= 0.0f || drag == 0.0f) return 0.0f;
        float abs = Math.abs(drag);
        return Math.signum(drag) * maxDist * (1.0f - (1.0f / (((ratio * abs) / maxDist) + 1.0f)));
    }

    public static float inverseRubberBand(float val, float ratio, float maxDist) {
        if (maxDist <= 0.0f) return val;
        float abs = Math.abs(val);
        if (abs >= maxDist) return Math.signum(val) * maxDist;
        if (ratio <= 0.0f) return val;
        return Math.signum(val) * ((maxDist * abs) / (ratio * (maxDist - abs)));
    }

    private static float clamp(float v, float lo, float hi) {
        return Math.max(lo, Math.min(hi, v));
    }

    private static float calculateMaxDeformScale(int w, int h) {
        float area = (float) w * (float) h;
        float fMax = Math.max(w, h);
        float fMin = Math.min(w, h);
        if (area <= DEFORM_K_MIN_AREA_PX || fMin <= 0.0f) return MAX_DEFORM_SCALE_BASE;
        double decay = Math.min(
                (DEFORM_K1 / 1_000_000.0) * Math.log(area / DEFORM_K_MIN_AREA_PX)
                        + (DEFORM_K2 / 1_000.0) * ((fMax / fMin) - 1.0),
                1.0
        );
        return Math.max(
                (MAX_DEFORM_SCALE_BASE - DEFORM_K_MIN_SCALE) * (float) (1.0 - decay) + DEFORM_K_MIN_SCALE,
                DEFORM_K_MIN_SCALE
        );
    }

    private static float calculatePressScale(Context ctx, int w, int h) {
        if (w <= 0 || h <= 0) return 1.0f;
        float area = (float) w * (float) h;
        float minW = dpToPx(ctx, PRESS_MIN_AREA_WIDTH_DP);
        float maxW = dpToPx(ctx, PRESS_MAX_AREA_WIDTH_DP);
        float minA = minW * minW;
        float maxA = maxW * maxW;
        float t = clamp((area - minA) / Math.max(1.0f, maxA - minA), 0.0f, 1.0f);
        float areaScale = PRESS_MIN_SCALE + (PRESS_MAX_SCALE - PRESS_MIN_SCALE) * t;
        float ar = Math.max((float) w / h, (float) h / w);
        if (ar <= PRESS_AR_THRESHOLD) return areaScale;
        float arT = clamp((ar - PRESS_AR_THRESHOLD) / (PRESS_AR_EXTREME - PRESS_AR_THRESHOLD), 0.0f, 1.0f);
        float arScale = PRESS_AR_BASE_SCALE + (PRESS_AR_EXTREME_SCALE - PRESS_AR_BASE_SCALE) * arT;
        return 0.5f * (areaScale + arScale);
    }

    private ColorOsPhysics(ViewGroup dock, View fab, View fabTouch) {
        this.dock = dock;
        this.fab = fab;
        this.fabTouch = fabTouch;
        Context ctx = dock.getContext();

        dockMotion = new TouchMotionController(ctx, dock, this::applyDock);
        fabMotion = fab != null ? new TouchMotionController(ctx, fab, this::applyFab) : null;

        glow = new Spring(0.0f, responseToStiffness(GLOW_IN_RESPONSE), bounceToDamping(GLOW_IN_BOUNCE), 1e-3f, v -> {
            float p = clamp(v, 0.0f, 1.0f);
            light.a = p;
            float baseR = 100.0f + (LIGHT_END_RADIUS_PX - 100.0f) * p;
            if (lightExtinguishing && p > 0.0f) {
                baseR += (LIGHT_END_RADIUS_PX * 2.0f) * (1.0f - p);
            }
            light.radius = baseR;
            light.invalidateSelf();
        });
        glowX = new Spring(0.0f, responseToStiffness(GLOW_FOLLOW_RESPONSE), bounceToDamping(GLOW_FOLLOW_BOUNCE), 1e-2f, v -> {
            light.x = v;
            light.invalidateSelf();
        });
        glowY = new Spring(0.0f, responseToStiffness(GLOW_FOLLOW_RESPONSE), bounceToDamping(GLOW_FOLLOW_BOUNCE), 1e-2f, v -> {
            light.y = v;
            light.invalidateSelf();
        });
        merge = new Spring(0.0f, MERGE_K, MERGE_D, 1e-3f, v -> applyFab());

        dock.getOverlay().add(light);
        if (dock.getParent() instanceof ViewGroup) {
            ((ViewGroup) dock.getParent()).setClipChildren(false);
        }
        collect(dock);
        dock.setOnTouchListener(this::onDock);

        if (fab != null) {
            fab.setBackground(new FabSkin(ctx));
            fab.setBackgroundTintList(null);
            fab.setStateListAnimator(null);
            fab.setElevation(0);
            fab.setClipToOutline(false);
            fab.setOutlineProvider(null);
            if (fab instanceof ViewGroup) {
                ((ViewGroup) fab).setClipChildren(false);
                ((ViewGroup) fab).setClipToPadding(false);
            }
        }
        final PressMaskDrawable fabMask = fab != null ? new PressMaskDrawable(ctx, true, 0.0f, 0.0f) : null;
        if (fab != null && fabMask != null) {
            fab.getOverlay().add(fabMask);
        }
        if (fabTouch != null && fabMotion != null) {
            fabTouch.setOnTouchListener((v, e) -> {
                if (fabMask != null) {
                    fabMask.setBounds(0, 0, v.getWidth(), v.getHeight());
                    int a = e.getActionMasked();
                    if (a == MotionEvent.ACTION_DOWN) fabMask.setPressed(true);
                    else if (a == MotionEvent.ACTION_UP || a == MotionEvent.ACTION_CANCEL) fabMask.setPressed(false);
                }
                fabMotion.onTouch(e);
                return false; // existing click listener still fires
            });
        }
    }

    private void collect(ViewGroup g) {
        for (int i = 0; i < g.getChildCount(); i++) {
            final View c = g.getChildAt(i);
            if (c.isClickable()) {
                items.add(c);
                c.setOnTouchListener(this::onDock);
            } else if (c instanceof ViewGroup) {
                collect((ViewGroup) c);
            }
        }
    }

    private void updateLightTarget(float rawX, float rawY, boolean snap) {
        float sx = Math.max(0.01f, dock.getScaleX());
        float sy = Math.max(0.01f, dock.getScaleY());
        float px = dock.getPivotX();
        float py = dock.getPivotY();
        float lx = px + (rawX - dockLoc[0] - dock.getTranslationX() - px) / sx;
        float ly = py + (rawY - dockLoc[1] - dock.getTranslationY() - py) / sy;
        if (snap) {
            glowX.snap(lx);
            glowY.snap(ly);
        } else {
            glowX.to(lx);
            glowY.to(ly);
        }
    }

    private boolean onDock(View v, MotionEvent e) {
        float x = e.getRawX();
        float y = e.getRawY();
        int w = Math.max(1, dock.getWidth());
        int h = Math.max(1, dock.getHeight());
        int action = e.getActionMasked();

        if (action == MotionEvent.ACTION_DOWN) {
            if (dock.getParent() instanceof View) {
                ((View) dock.getParent()).getLocationOnScreen(dockLoc);
                dockLoc[0] += dock.getLeft();
                dockLoc[1] += dock.getTop();
            } else {
                dock.getLocationOnScreen(dockLoc);
            }
            light.setBounds(0, 0, w, h);
            lightExtinguishing = false;
            updateLightTarget(x, y, true);
            glow.tuneResponseBounce(GLOW_IN_RESPONSE, GLOW_IN_BOUNCE);
            glow.to(1.0f);
        } else if (action == MotionEvent.ACTION_MOVE) {
            updateLightTarget(x, y, false);
        } else if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL) {
            if (action == MotionEvent.ACTION_CANCEL) {
                v.setPressed(false);
            }
            lightExtinguishing = true;
            glow.tuneResponseBounce(GLOW_OUT_RESPONSE, GLOW_OUT_BOUNCE);
            glow.to(0.0f);
        }

        dockMotion.onTouch(e);

        if (action == MotionEvent.ACTION_UP) {
            View hit = itemAt(x, y);
            if (hit != null && hit != v) {
                v.setPressed(false);
                hit.performClick(); // slide across to switch tab without double-click
                return true;
            }
        }
        return v == dock;
    }

    private View itemAt(float rawX, float rawY) {
        int[] p = new int[2];
        for (View c : items) {
            c.getLocationOnScreen(p);
            if (rawX >= p[0] && rawX < p[0] + c.getWidth()
                    && rawY >= p[1] && rawY < p[1] + c.getHeight()) return c;
        }
        return null;
    }

    private void applyDock() {
        dockMotion.applyTo(dock, 1.0f, 0.0f, 1.0f);
        dock.invalidate(); // keep BlurEngine.drawBackdrop() locked to screen coordinates
    }

    private void merge(boolean merged) {
        if (fab == null) return;
        if (merged) {
            travel = (fab.getLeft() + fab.getWidth() / 2f) - (dock.getRight() - fab.getWidth() / 2f);
            dock.setTranslationZ(fab.getElevation() + fab.getTranslationZ() + 1);
        }
        fab.setEnabled(!merged);
        if (fabTouch != null && fabTouch != fab) {
            fabTouch.setEnabled(!merged);
        }
        merge.to(merged ? 1.0f : 0.0f);
    }

    private void applyFab() {
        if (fab == null || fabMotion == null) return;
        float m = merge.x;
        float mergeScale = 1.0f - 0.15f * Math.max(0.0f, m);
        fabMotion.applyTo(fab, mergeScale, -travel * m, clamp((1.0f - m) * 5.0f, 0.0f, 1.0f));
    }

    /**
     * Reusable touch-motion controller mirroring COUITouchMotionAnimator:
     * - COUIRubberAnimatorUnit (translateX/Y)
     * - COUIDeformAnimatorUnit (area-conserving scaleX/Y with log-space diagonal blend + opposite-edge anchor)
     * - COUIPressAnimatorUnit (area + AR press shrink, composed additively around 1.0)
     * - Velocity-weighted release bounce interpolated by surface area
     */
    static final class TouchMotionController {
        private final Context ctx;
        private final View target;
        private final Spring tx, ty, sx, sy, press, anchorBiasX, anchorBiasY;
        private float startRawX, startRawY;
        private float maxStretchPx, maxDeformPx;
        private float handUpBaseResponse;
        private int lastW, lastH;

        TouchMotionController(Context ctx, View target, Runnable onUpdate) {
            this.ctx = ctx;
            this.target = target;
            float dragK = responseToStiffness(DRAG_RESPONSE);
            float dragD = bounceToDamping(DRAG_BOUNCE);
            tx = new Spring(0.0f, dragK, dragD, RUBBER_MIN_VIS, v -> onUpdate.run());
            ty = new Spring(0.0f, dragK, dragD, RUBBER_MIN_VIS, v -> onUpdate.run());
            sx = new Spring(1.0f, dragK, dragD, DEFORM_MIN_VIS, v -> onUpdate.run());
            sy = new Spring(1.0f, dragK, dragD, DEFORM_MIN_VIS, v -> onUpdate.run());
            press = new Spring(1.0f, responseToStiffness(JELLY_DOWN_RESPONSE), bounceToDamping(JELLY_DOWN_BOUNCE), PRESS_MIN_VIS, v -> onUpdate.run());
            // Smooth opposite-edge bias in [-1, 1] so crossing dx=0 or dy=0 never teleports the view
            anchorBiasX = new Spring(0.0f, dragK, 1.0f, 1e-3f, v -> onUpdate.run());
            anchorBiasY = new Spring(0.0f, dragK, 1.0f, 1e-3f, v -> onUpdate.run());
            maxStretchPx = dpToPx(ctx, MAX_STRETCH_DP);
            maxDeformPx = dpToPx(ctx, MAX_DEFORM_RUBBER_DP);
            handUpBaseResponse = HANDUP_SMALL_RESPONSE;
        }

        private void refreshSizeParams() {
            int w = target.getWidth();
            int h = target.getHeight();
            if (w <= 0 || h <= 0 || (w == lastW && h == lastH)) return;
            lastW = w;
            lastH = h;
            maxStretchPx = dpToPx(ctx, MAX_STRETCH_DP);
            maxDeformPx = dpToPx(ctx, MAX_DEFORM_RUBBER_DP);
            float area = (float) w * (float) h;
            float minRef = dpToPx(ctx, HANDUP_SMALL_REF_WIDTH_DP);
            float maxRef = dpToPx(ctx, HANDUP_LARGE_REF_WIDTH_DP);
            float minA = minRef * minRef;
            float maxA = maxRef * maxRef;
            float t = clamp((area - minA) / Math.max(1.0f, maxA - minA), 0.0f, 1.0f);
            float interp = HANDUP_AREA_BEZIER.getInterpolation(t);
            handUpBaseResponse = HANDUP_SMALL_RESPONSE + (HANDUP_LARGE_RESPONSE - HANDUP_SMALL_RESPONSE) * interp;
        }

        void onTouch(MotionEvent e) {
            refreshSizeParams();
            int w = Math.max(1, target.getWidth());
            int h = Math.max(1, target.getHeight());
            float ar = Math.max((float) w / h, (float) h / w);
            boolean candy = ar > PRESS_AR_THRESHOLD;
            int action = e.getActionMasked();

            switch (action) {
                case MotionEvent.ACTION_DOWN: {
                    // Seamless hand-off when grabbing mid-settle: keep live tx/ty & anchor
                    float effDx = Math.abs(tx.x) > 0.5f ? inverseRubberBand(tx.x, RUBBER_CURVE_RATIO, maxStretchPx) : 0.0f;
                    float effDy = Math.abs(ty.x) > 0.5f ? inverseRubberBand(ty.x, RUBBER_CURVE_RATIO, maxStretchPx) : 0.0f;
                    startRawX = e.getRawX() - effDx;
                    startRawY = e.getRawY() - effDy;
                    tx.v = 0.0f;
                    ty.v = 0.0f;
                    sx.v = 0.0f;
                    sy.v = 0.0f;
                    press.v = 0.0f;
                    float targetPress = calculatePressScale(ctx, w, h);
                    press.minVisible = PRESS_MIN_VIS;
                    press.tuneResponseBounce(candy ? CANDY_DOWN_RESPONSE : JELLY_DOWN_RESPONSE,
                            candy ? CANDY_DOWN_BOUNCE : JELLY_DOWN_BOUNCE);
                    press.to(targetPress);
                    break;
                }
                case MotionEvent.ACTION_MOVE: {
                    float dx = e.getRawX() - startRawX;
                    float dy = e.getRawY() - startRawY;
                    if (Math.abs(dx) < DEAD_ZONE_PX && Math.abs(dy) < DEAD_ZONE_PX) {
                        return;
                    }
                    // Smooth anchor bias: dx < 0 pins right (+1), dx > 0 pins left (-1); dy < 0 pins bottom (+1), dy > 0 pins top (-1)
                    anchorBiasX.to(clamp(-dx / ANCHOR_SMOOTH_PX, -1.0f, 1.0f));
                    anchorBiasY.to(clamp(-dy / ANCHOR_SMOOTH_PX, -1.0f, 1.0f));

                    // Rubber-band translation
                    float rtx = rubberBand(dx, RUBBER_CURVE_RATIO, maxStretchPx);
                    float rty = rubberBand(dy, RUBBER_CURVE_RATIO, maxStretchPx);

                    // Area-conserving deform with log-space diagonal blend
                    float maxScale = calculateMaxDeformScale(w, h);
                    float ax = Math.abs(dx);
                    float ay = Math.abs(dy);
                    float sxH = 1.0f + (rubberBand(ax, DEFORM_CURVE_RATIO, maxDeformPx) / Math.max(1.0f, maxDeformPx)) * (maxScale - 1.0f);
                    float syH = sxH > 0.0f ? 1.0f / sxH : 1.0f;
                    float syV = 1.0f + (rubberBand(ay, DEFORM_CURVE_RATIO, maxDeformPx) / Math.max(1.0f, maxDeformPx)) * (maxScale - 1.0f);
                    float sxV = syV > 0.0f ? 1.0f / syV : 1.0f;
                    float sum = ax + ay;
                    float targetSx, targetSy;
                    if (sum <= 0.0f) {
                        targetSx = 1.0f;
                        targetSy = 1.0f;
                    } else if (ay <= 0.0f) {
                        targetSx = sxH;
                        targetSy = syH;
                    } else if (ax <= 0.0f) {
                        targetSx = sxV;
                        targetSy = syV;
                    } else {
                        float wx = ax / sum;
                        float wy = ay / sum;
                        targetSx = (float) Math.exp(wx * Math.log(sxH) + wy * Math.log(sxV));
                        targetSy = (float) Math.exp(wx * Math.log(syH) + wy * Math.log(syV));
                    }

                    tx.tuneResponseBounce(DRAG_RESPONSE, DRAG_BOUNCE);
                    ty.tuneResponseBounce(DRAG_RESPONSE, DRAG_BOUNCE);
                    sx.tuneResponseBounce(DRAG_RESPONSE, DRAG_BOUNCE);
                    sy.tuneResponseBounce(DRAG_RESPONSE, DRAG_BOUNCE);
                    tx.to(rtx);
                    ty.to(rty);
                    sx.to(targetSx);
                    sy.to(targetSy);
                    break;
                }
                case MotionEvent.ACTION_UP:
                case MotionEvent.ACTION_CANCEL: {
                    float relK = responseToStiffness(handUpBaseResponse);
                    tx.v = 0.0f;
                    ty.v = 0.0f;
                    sx.v = 0.0f;
                    sy.v = 0.0f;
                    tx.tune(relK, RELEASE_DAMPING);
                    ty.tune(relK, RELEASE_DAMPING);
                    sx.tune(relK, RELEASE_DAMPING);
                    sy.tune(relK, RELEASE_DAMPING);
                    tx.to(0.0f);
                    ty.to(0.0f);
                    sx.to(1.0f);
                    sy.to(1.0f);
                    anchorBiasX.tune(relK, 1.0f);
                    anchorBiasY.tune(relK, 1.0f);
                    anchorBiasX.to(0.0f);
                    anchorBiasY.to(0.0f);

                    press.v = 0.0f;
                    press.minVisible = PRESS_HANDUP_MIN_VIS;
                    press.tune(responseToStiffness(candy ? CANDY_UP_RESPONSE : JELLY_UP_RESPONSE), RELEASE_DAMPING);
                    press.to(1.0f);
                    break;
                }
            }
        }

        void applyTo(View v, float extraScale, float extraTx, float alpha) {
            float w = Math.max(1.0f, v.getWidth());
            float h = Math.max(1.0f, v.getHeight());
            // Fixed center pivot so crossing dx=0 or dy=0 never teleports the view;
            // apply smooth opposite-edge compensation to the deform delta only
            v.setPivotX(w * 0.5f);
            v.setPivotY(h * 0.5f);
            float deformDx = sx.x - 1.0f;
            float deformDy = sy.x - 1.0f;
            float anchorShiftX = -anchorBiasX.x * (w * 0.5f) * deformDx;
            float anchorShiftY = -anchorBiasY.x * (h * 0.5f) * deformDy;
            float composedX = Math.max(0.5f, sx.x + press.x - 1.0f) * extraScale;
            float composedY = Math.max(0.5f, sy.x + press.x - 1.0f) * extraScale;
            v.setScaleX(composedX);
            v.setScaleY(composedY);
            v.setTranslationX(tx.x + anchorShiftX + extraTx);
            v.setTranslationY(ty.x + anchorShiftY);
            v.setRotation(0.0f);
            v.setAlpha(alpha);
        }
    }

    /** Damped spring stepped on Choreographer display frame clock. */
    static final class Spring implements Choreographer.FrameCallback {
        interface Out { void set(float v); }
        float x;
        float v;
        float minVisible;
        private float target;
        private float k, c;
        private final Out out;
        private long last;
        private boolean running;

        Spring(float start, float stiffness, float ratio, float minVisible, Out out) {
            this.x = this.target = start;
            this.minVisible = minVisible;
            tune(stiffness, ratio);
            this.out = out;
        }

        void tune(float stiffness, float ratio) {
            k = stiffness;
            c = 2.0f * ratio * (float) Math.sqrt(stiffness);
        }

        void tuneResponseBounce(float response, float bounce) {
            tune(responseToStiffness(response), bounceToDamping(bounce));
        }

        void snap(float val) {
            x = target = val;
            v = 0.0f;
            running = false;
            out.set(val);
        }

        void to(float t) {
            target = t;
            if (!running) {
                running = true;
                last = 0;
                Choreographer.getInstance().postFrameCallback(this);
            }
        }

        @Override public void doFrame(long now) {
            float left = last == 0 ? 1.0f / 60.0f : Math.min((now - last) / 1e9f, 0.032f);
            last = now;
            for (; left > 0.0f; left -= 0.004f) {
                float h = Math.min(left, 0.004f);
                v += (k * (target - x) - c * v) * h;
                x += v * h;
            }
            if (Math.abs(target - x) < minVisible && Math.abs(v) < minVisible * 62.5f) {
                x = target;
                v = 0.0f;
                running = false;
            } else {
                Choreographer.getInstance().postFrameCallback(this);
            }
            out.set(x);
        }
    }

    /** Clean-room spotlight under the finger matching dock TYPE_OPAQUE_MEDIUM_2 values (no physics changes). */
    private static final class Light extends Drawable {
        float x, y, a, radius = 300.0f;
        private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Path clip = new Path();

        @Override public void draw(Canvas c) {
            if (a <= 0.01f) return;
            Rect b = getBounds();
            float h = b.height();
            float peak = Math.min(1.0f, a);
            int maxA = Math.round(peak * 38.0f); // 0.15 * 255 in dark mode
            if (android.os.Build.VERSION.SDK_INT >= 29) {
                paint.setBlendMode(android.graphics.BlendMode.PLUS);
            }
            BlurEngine.buildSmoothRoundRect(clip, b.width(), h, h * 0.5f);
            // Smoothstep radial attenuation approximating Lambertian falloff
            paint.setShader(new RadialGradient(
                    x, y, Math.max(1.0f, radius),
                    new int[]{
                            Color.argb(maxA, 255, 255, 255),
                            Color.argb(Math.round(maxA * 0.84f), 255, 255, 255),
                            Color.argb(Math.round(maxA * 0.50f), 255, 255, 255),
                            Color.argb(Math.round(maxA * 0.16f), 255, 255, 255),
                            0x00FFFFFF
                    },
                    new float[]{0.0f, 0.25f, 0.50f, 0.75f, 1.0f},
                    Shader.TileMode.CLAMP));
            c.save();
            c.clipPath(clip);
            c.drawRect(b, paint);
            c.restore();
        }
        @Override public void setAlpha(int alpha) {}
        @Override public void setColorFilter(ColorFilter f) {}
        @Override public int getOpacity() { return PixelFormat.TRANSLUCENT; }
    }

    /**
     * Reusable stock COUIMaskEffectDrawable press mask:
     * #33FFFFFF dark / #1F000000 light, spring r=0.30, b=0.0, minimum visible press 0.70.
     * Supports circular buttons (FAB) and inset rounded-rect rows (popup menu items).
     */
    static final class PressMaskDrawable extends Drawable {
        private final boolean dark;
        private final boolean isCircle;
        private final boolean allowMinPress;
        private final float marginHPx;
        private final float radiusPx;
        private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Path clip = new Path();
        private final Spring progress;
        private boolean pendingRelease;
        private boolean isPressed;

        PressMaskDrawable(Context ctx, boolean isCircle, float marginHPx, float radiusPx) {
            this(ctx, isCircle, marginHPx, radiusPx, true);
        }

        PressMaskDrawable(Context ctx, boolean isCircle, float marginHPx, float radiusPx, boolean allowMinPress) {
            this.dark = UiTheme.isDark(ctx);
            this.isCircle = isCircle;
            this.allowMinPress = allowMinPress;
            this.marginHPx = marginHPx;
            this.radiusPx = radiusPx;
            paint.setColor(dark ? 0x33FFFFFF : 0x1F000000);
            paint.setAlpha(0);
            this.progress = new Spring(0.0f, responseToStiffness(0.30f), bounceToDamping(0.0f), 0.002f, this::onProgress);
        }

        private void onProgress(float v) {
            float p = clamp(v, 0.0f, 1.0f);
            if (pendingRelease && p >= 0.70f) {
                pendingRelease = false;
                progress.to(0.0f);
            }
            int baseA = dark ? 0x33 : 0x1F;
            paint.setAlpha(Math.round(baseA * p));
            invalidateSelf();
        }

        void setPressed(boolean pressed) {
            if (this.isPressed == pressed) return;
            this.isPressed = pressed;
            if (pressed) {
                pendingRelease = false;
                progress.to(1.0f);
            } else if (allowMinPress && progress.x < 0.70f) {
                // Guarantee minimum visible press flash on quick button taps (stock touchType=0)
                pendingRelease = true;
            } else {
                pendingRelease = false;
                progress.to(0.0f);
            }
        }

        /** Immediate clear matching stock COUIMaskEffectDrawable touchType=1 (no duplicate lingering bars). */
        void clearImmediate() {
            this.isPressed = false;
            this.pendingRelease = false;
            this.progress.snap(0.0f);
        }

        @Override public void draw(Canvas c) {
            int a = paint.getAlpha();
            if (a <= 0) return;
            Rect b = getBounds();
            if (b.isEmpty()) return;
            if (isCircle) {
                float r = Math.min(b.width(), b.height()) * 0.5f;
                c.drawCircle(b.exactCenterX(), b.exactCenterY(), r, paint);
            } else {
                float w = Math.max(0.0f, b.width() - marginHPx * 2.0f);
                float h = b.height();
                if (w <= 0.0f || h <= 0.0f) return;
                float r = Math.min(radiusPx, Math.min(w, h) * 0.5f);
                c.save();
                c.translate(b.left + marginHPx, b.top);
                BlurEngine.buildSmoothRoundRect(clip, w, h, r);
                c.drawPath(clip, paint);
                c.restore();
            }
        }
        @Override public void setAlpha(int alpha) {}
        @Override public void setColorFilter(ColorFilter f) {}
        @Override public int getOpacity() { return PixelFormat.TRANSLUCENT; }
    }

    /**
     * Stock ColorOS dialer button skin (no Oplus hidden APIs):
     * - Flat body: #FF24B232 (dark, couiColorContainerTheme; matches stock rendered #25AB33)
     *   / #FF00BD13 (light, scene_color_dialpad_call_button_bg)
     * - No rim/stroke when unfocused (COUIStrokeDrawable is focus-only)
     * - Downward-only caustic crescent glow: stock renders #000000 on left/right/top and a
     *   tight bottom crescent (x within button width, fading to 0 by ~11dp below bottom edge).
     *   Shifted circle (dy = 0.60 * r, R = 0.805 * r) with #177521 dark / #00850D light
     *   matches the measured stock 2D profile within ~1-2/255, with zero side/top bleed.
     */
    private static final class FabSkin extends Drawable {
        private static final int FILL_DARK = 0xFF24B232;
        private static final int FILL_LIGHT = 0xFF00BD13;
        private static final float GLOW_SHIFT_Y_RATIO = 0.60f;
        private static final float GLOW_RADIUS_RATIO = 0.805f;
        private static final int AMBIENT_COLOR = 0x1E000000;

        private final Context ctx;
        private final boolean dark;
        private final Paint ambient = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint glow = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint body = new Paint(Paint.ANTI_ALIAS_FLAG);
        private float glowShiftY;
        private float glowRadius;
        private float ambShiftY;
        private float ambRadius;

        FabSkin(Context ctx) {
            this.ctx = ctx;
            this.dark = UiTheme.isDark(ctx);
            body.setColor(dark ? FILL_DARK : FILL_LIGHT);
            body.setStyle(Paint.Style.FILL);
        }

        @Override protected void onBoundsChange(Rect b) {
            float d = Math.min(b.width(), b.height());
            float r = d * 0.5f;
            float cx = b.exactCenterX();
            float cy = b.exactCenterY();
            glowShiftY = r * GLOW_SHIFT_Y_RATIO;
            glowRadius = r * GLOW_RADIUS_RATIO;
            int gr = dark ? 0x17 : 0x00;
            int gg = dark ? 0x75 : 0x85;
            int gb = dark ? 0x21 : 0x0D;
            glow.setShader(new RadialGradient(
                    cx, cy + glowShiftY, Math.max(1.0f, glowRadius),
                    new int[]{
                            Color.argb(128, gr, gg, gb),
                            Color.argb(100, gr, gg, gb),
                            Color.argb(72, gr, gg, gb),
                            Color.argb(33, gr, gg, gb),
                            Color.argb(13, gr, gg, gb),
                            Color.argb(0, gr, gg, gb)
                    },
                    new float[]{0.50f, 0.62f, 0.73f, 0.85f, 0.94f, 1.0f},
                    Shader.TileMode.CLAMP
            ));
            // Keep ambient shadow tucked under the same bottom crescent (no side/top halo)
            ambShiftY = glowShiftY;
            ambRadius = glowRadius;
            ambient.setShader(new RadialGradient(
                    cx, cy + ambShiftY, Math.max(1.0f, ambRadius),
                    new int[]{AMBIENT_COLOR, 0x00000000},
                    new float[]{0.55f, 1.0f},
                    Shader.TileMode.CLAMP
            ));
        }

        @Override public void draw(Canvas c) {
            Rect b = getBounds();
            if (b.isEmpty()) return;
            float cx = b.exactCenterX();
            float cy = b.exactCenterY();
            float r = Math.min(b.width(), b.height()) * 0.5f;
            c.drawCircle(cx, cy + ambShiftY, ambRadius, ambient);
            c.drawCircle(cx, cy + glowShiftY, glowRadius, glow);
            c.drawCircle(cx, cy, r, body);
        }
        @Override public void setAlpha(int alpha) {}
        @Override public void setColorFilter(ColorFilter f) {}
        @Override public int getOpacity() { return PixelFormat.TRANSLUCENT; }
    }
}
