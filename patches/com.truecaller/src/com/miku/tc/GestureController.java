package com.miku.tc;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.ValueAnimator;
import android.app.Activity;
import android.os.SystemClock;
import android.view.ActionMode;
import android.view.KeyEvent;
import android.view.Menu;
import android.view.MenuItem;
import android.view.MotionEvent;
import android.view.SearchEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import android.view.accessibility.AccessibilityEvent;

import java.lang.ref.WeakReference;

/**
 * Single unified Window.Callback handling continuous vertical rubber-band overscroll
 * (with seamless multi-finger pull chaining), fling-to-edge momentum overshoot on
 * Calls & Contacts, and Back/touch passthrough when GlassPopupMenu is open.
 * Horizontal dock-tab swipe is intentionally removed — navigation is dock-only.
 */
final class GestureController {
    private static WeakReference<Window> sInstalledWindowRef;
    static volatile boolean sOverscrollActive;

    private GestureController() {}

    static void install(Activity activity) {
        if (activity == null) return;
        Window window = activity.getWindow();
        if (window == null) return;
        if (sInstalledWindowRef != null && sInstalledWindowRef.get() == window) {
            ModernUiHelper.requestBlurRebuild();
            return;
        }
        Window.Callback current = window.getCallback();
        if (current == null || current instanceof UnifiedCallback) {
            sInstalledWindowRef = new WeakReference<>(window);
            return;
        }
        window.setCallback(new UnifiedCallback(current, activity));
        sInstalledWindowRef = new WeakReference<>(window);
    }

    static int readLiveTab(Activity activity) {
        if (activity != null) {
            View bar = activity.findViewById(UiTheme.ID_BOTTOM_BAR);
            if (bar != null) {
                try {
                    int id = (Integer) bar.getClass().getMethod("getSelectedItemId").invoke(bar);
                    if (id == UiTheme.ID_MENU_ITEM_CALLS) return UiTheme.TAB_CALLS;
                    if (id == UiTheme.ID_MENU_ITEM_MESSAGES) return UiTheme.TAB_MESSAGES;
                    if (id == UiTheme.ID_MENU_ITEM_VOICEMAIL) return UiTheme.TAB_CONTACTS;
                } catch (Throwable ignored) {}
            }
        }
        return ModernUiHelper.getActiveTab();
    }

    static boolean switchToDockTab(Activity activity, int tab) {
        if (activity == null || tab < 0 || tab > 2) return false;
        int itemId = (tab == UiTheme.TAB_CALLS)
            ? UiTheme.ID_MENU_ITEM_CALLS
            : (tab == UiTheme.TAB_MESSAGES ? UiTheme.ID_MENU_ITEM_MESSAGES : UiTheme.ID_MENU_ITEM_VOICEMAIL);
        try {
            View bar = activity.findViewById(UiTheme.ID_BOTTOM_BAR);
            if (bar == null) return false;
            bar.getClass().getMethod("setSelectedItemId", int.class).invoke(bar, itemId);
            return true;
        } catch (Throwable ignored) {
            return false;
        }
    }

    private static final class UnifiedCallback implements Window.Callback {
        private static final int MODE_NONE = 0;
        private static final int MODE_OVERSCROLL = 1;
        private static final int MODE_VERTICAL_SCROLL = 2;

        private final Window.Callback orig;
        private final Activity activity;
        private final int touchSlop;
        private final float maxPullPx;
        private final float kPull;

        private int mode = MODE_NONE;
        private boolean inListZone;
        private boolean dispatchingSynthetic;
        private int activePointerId = -1;
        private float startRawX;
        private float startRawY;
        private float lastRawY;
        private float accumRawPull;
        private long syntheticDownTime;
        private ViewGroup activeList;
        private VelocityTracker vt;
        private ValueAnimator springAnim;
        private int flingGen;
        private Runnable flingRunnable;
        private ViewGroup flingRv;

        UnifiedCallback(Window.Callback orig, Activity activity) {
            this.orig = orig;
            this.activity = activity;
            this.touchSlop = ViewConfiguration.get(activity).getScaledTouchSlop();
            int h = activity.getResources().getDisplayMetrics().heightPixels;
            this.maxPullPx = Math.max(UiTheme.dp(activity, 300), h * 0.36f);
            this.kPull = this.maxPullPx * 1.28f;
        }

        private float rawX(MotionEvent ev, int idx) {
            return (ev.getRawX() - ev.getX()) + ev.getX(idx);
        }

        private float rawY(MotionEvent ev, int idx) {
            return (ev.getRawY() - ev.getY()) + ev.getY(idx);
        }

        private float easePull(float raw) {
            float abs = Math.abs(raw);
            float v = maxPullPx * (float) (1.0 - Math.exp(-abs / kPull));
            return raw >= 0.0f ? v : -v;
        }

        private float inverseEasePull(float ty) {
            float abs = Math.min(Math.abs(ty), maxPullPx * 0.99f);
            float raw = (float) (-kPull * Math.log(1.0 - (abs / maxPullPx)));
            return ty >= 0.0f ? raw : -raw;
        }

        private void cancelSpring() {
            if (springAnim != null) {
                springAnim.cancel();
                springAnim = null;
            }
        }

        private void stopFlingWatch() {
            flingGen++;
            if (flingRv != null && flingRunnable != null) {
                flingRv.removeCallbacks(flingRunnable);
            }
            flingRv = null;
            flingRunnable = null;
        }

        private void recycleVt() {
            if (vt != null) {
                vt.recycle();
                vt = null;
            }
        }

        private void resetGesture() {
            mode = MODE_NONE;
            inListZone = false;
            activePointerId = -1;
            accumRawPull = 0.0f;
            syntheticDownTime = 0L;
            activeList = null;
            recycleVt();
        }

        private void sendSynthetic(MotionEvent ref, int action, long downTime, float x, float y) {
            dispatchingSynthetic = true;
            MotionEvent ev = null;
            try {
                long now = SystemClock.uptimeMillis();
                long dt = downTime > 0 ? downTime : now;
                ev = MotionEvent.obtain(dt, now, action, x, y, ref.getMetaState());
                orig.dispatchTouchEvent(ev);
            } catch (Throwable ignored) {
            } finally {
                if (ev != null) ev.recycle();
                dispatchingSynthetic = false;
            }
        }

        private void startSpringBack(final ViewGroup rv) {
            if (rv == null) return;
            cancelSpring();
            final float startTy = rv.getTranslationY();
            if (Math.abs(startTy) < 0.5f) {
                rv.setTranslationY(0.0f);
                sOverscrollActive = false;
                return;
            }
            sOverscrollActive = true;
            final ValueAnimator anim = ValueAnimator.ofFloat(0.0f, 1.0f);
            anim.setDuration(520);
            anim.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
                @Override
                public void onAnimationUpdate(ValueAnimator a) {
                    float t = (Float) a.getAnimatedValue();
                    // Plush spongy non-negative cushion decay (never flips sign into negative overscroll!)
                    float decay = (float) ((1.0 + 4.4 * t) * Math.exp(-5.8 * t) * (1.0 - t * t));
                    rv.setTranslationY(startTy * decay);
                }
            });
            anim.addListener(new AnimatorListenerAdapter() {
                @Override
                public void onAnimationEnd(Animator animation) {
                    rv.setTranslationY(0.0f);
                    if (springAnim == anim) springAnim = null;
                    sOverscrollActive = false;
                }

                @Override
                public void onAnimationCancel(Animator animation) {
                    if (springAnim == anim) springAnim = null;
                }
            });
            springAnim = anim;
            anim.start();
        }

        private void startMomentumOvershoot(final ViewGroup rv, final float dir, float speed) {
            if (rv == null) return;
            cancelSpring();
            float s = Math.max(350.0f, Math.min(9500.0f, speed));
            final float amp = Math.min(maxPullPx * 0.68f, Math.max(UiTheme.dp(activity, 20), s * 0.044f));
            long dur = Math.max(480L, Math.min(680L, Math.round(460.0f + amp * 0.62f)));
            sOverscrollActive = true;
            final ValueAnimator anim = ValueAnimator.ofFloat(0.0f, 1.0f);
            anim.setDuration(dur);
            anim.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
                @Override
                public void onAnimationUpdate(ValueAnimator a) {
                    float t = (Float) a.getAnimatedValue();
                    float pulse = (float) (Math.sin(Math.PI * Math.pow(t, 0.52)) * Math.exp(-3.0 * t) * (1.0 - t * t));
                    rv.setTranslationY(dir * amp * pulse);
                }
            });
            anim.addListener(new AnimatorListenerAdapter() {
                @Override
                public void onAnimationEnd(Animator animation) {
                    rv.setTranslationY(0.0f);
                    if (springAnim == anim) springAnim = null;
                    sOverscrollActive = false;
                }

                @Override
                public void onAnimationCancel(Animator animation) {
                    if (springAnim == anim) springAnim = null;
                }
            });
            springAnim = anim;
            anim.start();
        }

        private void startFlingWatch(final ViewGroup rv, final float releaseVy) {
            if (rv == null || Math.abs(releaseVy) < 420.0f) return;
            stopFlingWatch();
            final boolean towardTop = releaseVy > 0.0f;
            final int watchTab = readLiveTab(activity);
            final int gen = ++flingGen;
            final long startNs = System.nanoTime();
            final long[] lastNs = {startNs};
            final float[] lastOff = {ModernUiHelper.computeVerticalScrollOffset(rv)};
            final float[] estSpeed = {Math.abs(releaseVy)};
            final int[] still = {0};
            final boolean[] sawMove = {false};

            flingRv = rv;
            flingRunnable = new Runnable() {
                @Override
                public void run() {
                    if (gen != flingGen || readLiveTab(activity) != watchTab || !rv.isShown()) return;
                    long now = System.nanoTime();
                    if (now - startNs > 1_800_000_000L) {
                        stopFlingWatch();
                        return;
                    }
                    float off = ModernUiHelper.computeVerticalScrollOffset(rv);
                    float dt = Math.max(0.001f, (now - lastNs[0]) / 1_000_000_000.0f);
                    float delta = Math.abs(off - lastOff[0]);
                    if (delta > 0.5f && delta < 2000.0f) {
                        sawMove[0] = true;
                        still[0] = 0;
                        estSpeed[0] = estSpeed[0] * 0.55f + (delta / dt) * 0.45f;
                    } else if (sawMove[0]) {
                        still[0]++;
                    } else {
                        estSpeed[0] *= 0.94f;
                        still[0]++;
                    }
                    lastOff[0] = off;
                    lastNs[0] = now;

                    boolean hitEdge = towardTop
                        ? (!rv.canScrollVertically(-1) || off <= 3.0f)
                        : !rv.canScrollVertically(1);
                    if (hitEdge) {
                        float sp = Math.max(estSpeed[0], Math.abs(releaseVy) * 0.42f);
                        stopFlingWatch();
                        if (sp > 320.0f) {
                            startMomentumOvershoot(rv, towardTop ? 1.0f : -1.0f, sp);
                        }
                        return;
                    }
                    if (still[0] >= 24) {
                        stopFlingWatch();
                        return;
                    }
                    rv.postOnAnimation(this);
                }
            };
            rv.postOnAnimation(flingRunnable);
        }

        private ViewGroup currentList(int tab) {
            if (tab == UiTheme.TAB_CALLS) return ModernUiHelper.getHistoryList();
            if (tab == UiTheme.TAB_CONTACTS) return ModernUiHelper.getContactsList();
            return null;
        }

        @Override
        public boolean dispatchTouchEvent(MotionEvent ev) {
            if (dispatchingSynthetic || ev == null) {
                return orig.dispatchTouchEvent(ev);
            }
            if (GlassPopupMenu.isShowing()) {
                return orig.dispatchTouchEvent(ev);
            }
            BlurEngine.noteUserTouch();
            int action = ev.getActionMasked();

            if (action == MotionEvent.ACTION_DOWN) {
                stopFlingWatch();
                resetGesture();
                int tab = readLiveTab(activity);
                ViewGroup list = currentList(tab);
                activeList = (list != null && list.isShown()) ? list : null;

                activePointerId = ev.getPointerId(0);
                startRawX = rawX(ev, 0);
                startRawY = rawY(ev, 0);
                lastRawY = startRawY;

                int w = activity.getResources().getDisplayMetrics().widthPixels;
                int h = activity.getResources().getDisplayMetrics().heightPixels;
                float topLimit = UiTheme.headerBtnTop(activity) + UiTheme.refPx(activity, UiTheme.REF_HEADER_BTN_SIZE);
                float botLimit = h - UiTheme.dockHeight(activity) - UiTheme.dockBottomMargin(activity) - UiTheme.dp(activity, 6);
                float rightListLimit = (tab == UiTheme.TAB_CONTACTS) ? (w - UiTheme.refPx(activity, 70.0f)) : w;

                if (startRawY > topLimit && startRawY < botLimit && activeList != null && startRawX < rightListLimit) {
                    inListZone = true;
                    vt = VelocityTracker.obtain();
                    vt.addMovement(ev);
                }

                // Catch only a clearly stretched list (>24px); if nearly settled at rest, snap to 0 so normal scrolling starts instantly
                if (activeList != null && startRawY < botLimit) {
                    float curTy = activeList.getTranslationY();
                    float absTy = Math.abs(curTy);
                    if (absTy > 24.0f) {
                        cancelSpring();
                        inListZone = true;
                        accumRawPull = inverseEasePull(curTy);
                        mode = MODE_OVERSCROLL;
                        sOverscrollActive = true;
                        return true;
                    } else if (absTy > 0.0f) {
                        cancelSpring();
                        activeList.setTranslationY(0.0f);
                        sOverscrollActive = false;
                    }
                }
                return orig.dispatchTouchEvent(ev);
            }

            if (action == MotionEvent.ACTION_POINTER_DOWN) {
                // Multi-finger pull chaining: seamlessly hand off anchor to the new finger
                if (inListZone && activeList != null) {
                    int idx = ev.getActionIndex();
                    activePointerId = ev.getPointerId(idx);
                    startRawX = rawX(ev, idx);
                    startRawY = rawY(ev, idx);
                    lastRawY = startRawY;
                    if (mode == MODE_OVERSCROLL) return true;
                }
                return orig.dispatchTouchEvent(ev);
            }

            if (action == MotionEvent.ACTION_POINTER_UP) {
                int idx = ev.getActionIndex();
                if (ev.getPointerId(idx) == activePointerId) {
                    int nextIdx = (idx == 0) ? 1 : 0;
                    if (nextIdx < ev.getPointerCount()) {
                        activePointerId = ev.getPointerId(nextIdx);
                        startRawX = rawX(ev, nextIdx);
                        startRawY = rawY(ev, nextIdx);
                        lastRawY = startRawY;
                    }
                }
                if (mode == MODE_OVERSCROLL) return true;
                return orig.dispatchTouchEvent(ev);
            }

            if (action == MotionEvent.ACTION_MOVE) {
                if (vt != null) vt.addMovement(ev);
                int idx = ev.findPointerIndex(activePointerId);
                if (idx < 0) {
                    idx = 0;
                    activePointerId = ev.getPointerId(0);
                    lastRawY = rawY(ev, 0);
                }
                float cx = rawX(ev, idx);
                float cy = rawY(ev, idx);
                float dx = cx - startRawX;
                float dy = cy - startRawY;
                float stepDy = cy - lastRawY;
                lastRawY = cy;

                // Already in continuous rubber-band stretch
                if (mode == MODE_OVERSCROLL && activeList != null) {
                    // Guard single-frame pointer-handoff spikes so the list can never teleport to 0
                    float safeStep = Math.max(-280.0f, Math.min(280.0f, stepDy));
                    float nextAccum = accumRawPull + safeStep;
                    boolean crossedZero = (accumRawPull > 0.0f && nextAccum <= 0.0f) || (accumRawPull < 0.0f && nextAccum >= 0.0f);
                    boolean wrongEdge = (nextAccum < 0.0f && activeList.canScrollVertically(1))
                        || (nextAccum > 0.0f && activeList.canScrollVertically(-1)
                            && ModernUiHelper.computeVerticalScrollOffset(activeList) > 1.5f);
                    if (crossedZero || wrongEdge) {
                        // Crossed back through 0 or list can scroll normally -> hand cleanly to RecyclerView
                        accumRawPull = 0.0f;
                        activeList.setTranslationY(0.0f);
                        sOverscrollActive = false;
                        mode = MODE_VERTICAL_SCROLL;
                        startRawX = cx;
                        startRawY = cy;
                        syntheticDownTime = SystemClock.uptimeMillis();
                        sendSynthetic(ev, MotionEvent.ACTION_DOWN, syntheticDownTime, cx, cy);
                        return true;
                    }
                    accumRawPull = nextAccum;
                    activeList.setTranslationY(easePull(accumRawPull));
                    return true;
                }

                // Decide gesture direction on first move past slop
                if (mode == MODE_NONE) {
                    float adx = Math.abs(dx);
                    float ady = Math.abs(dy);
                    if (inListZone && ady > touchSlop && ady >= adx) {
                        mode = MODE_VERTICAL_SCROLL;
                    }
                }

                // While scrolling vertically (or entering overscroll right at an edge)
                if (mode == MODE_VERTICAL_SCROLL && inListZone && activeList != null) {
                    boolean canUp = activeList.canScrollVertically(-1)
                        && ModernUiHelper.computeVerticalScrollOffset(activeList) > 1.5f;
                    boolean canDown = activeList.canScrollVertically(1);
                    boolean pullTop = (stepDy > 0.5f && !canUp);
                    boolean pullBot = (stepDy < -0.5f && !canDown);
                    if (pullTop || pullBot) {
                        cancelSpring();
                        mode = MODE_OVERSCROLL;
                        sOverscrollActive = true;
                        float curTy = activeList.getTranslationY();
                        accumRawPull = (Math.abs(curTy) > 0.5f ? inverseEasePull(curTy) : 0.0f) + stepDy;
                        syntheticDownTime = 0L;
                        activeList.setTranslationY(easePull(accumRawPull));
                        sendSynthetic(ev, MotionEvent.ACTION_CANCEL, 0, cx, cy);
                        return true;
                    }
                    if (syntheticDownTime > 0L) {
                        sendSynthetic(ev, MotionEvent.ACTION_MOVE, syntheticDownTime, cx, cy);
                        return true;
                    }
                }
                return orig.dispatchTouchEvent(ev);
            }

            if (action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL) {
                float vy = 0.0f;
                if (vt != null) {
                    vt.addMovement(ev);
                    vt.computeCurrentVelocity(1000, 12000.0f);
                    int pid = activePointerId >= 0 ? activePointerId : ev.getPointerId(0);
                    try {
                        vy = vt.getYVelocity(pid);
                    } catch (Throwable ignored) {
                        vy = vt.getYVelocity();
                    }
                }

                int finishedMode = mode;
                ViewGroup rv = activeList;
                boolean hadListZone = inListZone;
                long synDown = syntheticDownTime;
                resetGesture();

                if (finishedMode == MODE_OVERSCROLL || (rv != null && Math.abs(rv.getTranslationY()) > 0.5f)) {
                    startSpringBack(rv);
                    return true;
                }

                if (rv != null && hadListZone && action == MotionEvent.ACTION_UP && Math.abs(vy) >= 420.0f) {
                    startFlingWatch(rv, vy);
                }
                if (synDown > 0L) {
                    sendSynthetic(ev, action, synDown, ev.getX(), ev.getY());
                    return true;
                }
                return orig.dispatchTouchEvent(ev);
            }

            return orig.dispatchTouchEvent(ev);
        }

        @Override
        public boolean dispatchKeyEvent(KeyEvent e) {
            if (e != null && e.getKeyCode() == KeyEvent.KEYCODE_BACK && GlassPopupMenu.isShowing()) {
                if (e.getAction() == KeyEvent.ACTION_UP) GlassPopupMenu.dismissIfShowing();
                return true;
            }
            return orig.dispatchKeyEvent(e);
        }
        @Override public boolean dispatchKeyShortcutEvent(KeyEvent e) { return orig.dispatchKeyShortcutEvent(e); }
        @Override public boolean dispatchTrackballEvent(MotionEvent e) { return orig.dispatchTrackballEvent(e); }
        @Override public boolean dispatchGenericMotionEvent(MotionEvent e) { return orig.dispatchGenericMotionEvent(e); }
        @Override public boolean dispatchPopulateAccessibilityEvent(AccessibilityEvent e) { return orig.dispatchPopulateAccessibilityEvent(e); }
        @Override public View onCreatePanelView(int f) { return orig.onCreatePanelView(f); }
        @Override public boolean onCreatePanelMenu(int f, Menu m) { return orig.onCreatePanelMenu(f, m); }
        @Override public boolean onPreparePanel(int f, View v, Menu m) { return orig.onPreparePanel(f, v, m); }
        @Override public boolean onMenuOpened(int f, Menu m) { return orig.onMenuOpened(f, m); }
        @Override public boolean onMenuItemSelected(int f, MenuItem i) { return orig.onMenuItemSelected(f, i); }
        @Override public void onWindowAttributesChanged(WindowManager.LayoutParams a) { orig.onWindowAttributesChanged(a); }
        @Override public void onContentChanged() { orig.onContentChanged(); }
        @Override
        public void onWindowFocusChanged(boolean hasFocus) {
            orig.onWindowFocusChanged(hasFocus);
            if (hasFocus) ModernUiHelper.requestBlurRebuild();
        }
        @Override public void onAttachedToWindow() { orig.onAttachedToWindow(); }
        @Override public void onDetachedFromWindow() { orig.onDetachedFromWindow(); }
        @Override public void onPanelClosed(int f, Menu m) { orig.onPanelClosed(f, m); }
        @Override public boolean onSearchRequested() { return orig.onSearchRequested(); }
        @Override public boolean onSearchRequested(SearchEvent e) { return orig.onSearchRequested(e); }
        @Override public ActionMode onWindowStartingActionMode(ActionMode.Callback c) { return orig.onWindowStartingActionMode(c); }
        @Override public ActionMode onWindowStartingActionMode(ActionMode.Callback c, int t) { return orig.onWindowStartingActionMode(c, t); }
        @Override public void onActionModeStarted(ActionMode m) { orig.onActionModeStarted(m); }
        @Override public void onActionModeFinished(ActionMode m) { orig.onActionModeFinished(m); }
    }
}
