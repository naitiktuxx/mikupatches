package com.miku.tc;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.res.ColorStateList;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.RippleDrawable;
import android.os.Build;
import android.view.Gravity;
import android.view.Menu;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.view.Window;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.TextView;

import java.lang.ref.WeakReference;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.List;

/**
 * Clean-sheet façade preserving every hook signature called by modern_ui.py
 * and clean_ui.py, backed by modular BlurEngine, GestureController,
 * CallLogController, GlassPopupMenu, and HeaderAndDockViews.
 */
public final class ModernUiHelper {
    public static final int FEATURE_HD = UiTheme.FEATURE_HD;
    public static final int FEATURE_VOWIFI = UiTheme.FEATURE_VOWIFI;

    private static volatile int sActiveTab = UiTheme.TAB_CALLS;
    private static volatile float sCallsScrollPx;
    private static volatile float sContactsScrollPx;

    private static WeakReference<ViewGroup> sHistoryListRef;
    private static WeakReference<ViewGroup> sContactsListRef;
    private static WeakReference<Object> sCallsListStateRef;
    private static WeakReference<HeaderAndDockViews.DockActiveCapsuleView> sDockCapsuleRef;
    private static WeakReference<HeaderAndDockViews.NativeHeaderView> sHeaderViewRef;
    private static WeakReference<View> sAzIndexViewRef;
    private static WeakReference<View> sAppBarRef;
    private static WeakReference<FrameLayout> sOverlayHostRef;
    private static WeakReference<View> sFragRef;
    private static volatile float sLastBlurScrollKey;

    private static boolean sChildAdapterPosLookedUp;
    private static Method sMethodChildAdapterPos;
    private static boolean sSafeBannerResetDone;
    private static boolean sLazyLookedUp;
    private static Field sFldLazyPos;
    private static Field sFldLazyIdx;
    private static Field sFldLazyOff;
    private static Method sMethodStateInt;

    private ModernUiHelper() {}

    // -------------------------------------------------------------------------
    // Public hook entrypoints (exact signatures required by modern_ui.py)
    // -------------------------------------------------------------------------

    public static void addFavoritesMenuItem(Context ctx, Menu menu) {
        GlassPopupMenu.addFavoritesMenuItem(ctx, menu);
    }

    public static boolean tryShowGlassPopupMenu(Object popupMenuObj) {
        return GlassPopupMenu.tryShowGlassPopupMenu(popupMenuObj);
    }

    public static void bindNativeCallRow(View view, Object item) {
        CallLogController.bindNativeCallRow(view, item);
    }

    public static List<?> onCallsListUpdated(Object model, List<?> list) {
        return CallLogController.onCallsListUpdated(model, list);
    }

    public static int getRealCallFeatures(Context ctx, String number, long tsMs) {
        return CallLogController.getFeatures(ctx, number, tsMs);
    }

    public static void markCallIconColor(ImageView iv, int color) {
        CallLogController.markCallIconColor(iv, color);
    }

    public static void styleCallInfoIcon(ImageView iv) {
        CallLogController.styleInfoButton(iv);
    }

    public static Paint clearBadgePaint(Paint p) {
        if (p != null) {
            p.setColor(0);
            p.setAlpha(0);
        }
        return p;
    }

    public static int getAvatarColorForKey(String key) {
        return UiTheme.avatarColorForKey(key);
    }

    public static Integer[] getNativeAvatarBgColors() {
        return UiTheme.NATIVE_AVATAR_BG;
    }

    public static Integer[] getNativeAvatarTextColors() {
        return UiTheme.NATIVE_AVATAR_TEXT;
    }

    public static Drawable getTransparentDrawable() {
        return UiTheme.transparentDrawable();
    }

    public static float refDp(Context ctx, float refVal) {
        return UiTheme.refDp(ctx, refVal);
    }

    public static int refPx(Context ctx, float refVal) {
        return UiTheme.refPx(ctx, refVal);
    }

    public static float getCallsTopPaddingDp() {
        float d = UiTheme.sDensity > 0.0f ? UiTheme.sDensity : 3.5f;
        return (UiTheme.sStatusBarPx > 0 ? UiTheme.sStatusBarPx / d : 40.0f)
            + (((UiTheme.sScreenWidthPx / d) / UiTheme.REF_W) * 232.0f);
    }

    public static float getCallsBottomPaddingDp() {
        float d = UiTheme.sDensity > 0.0f ? UiTheme.sDensity : 3.5f;
        return Math.max(
            ((UiTheme.sScreenWidthPx / d) / UiTheme.REF_W) * UiTheme.REF_DOCK_BOTTOM_MARGIN,
            (UiTheme.sNavBarPx > 0 ? UiTheme.sNavBarPx / d : UiTheme.DOCK_SIDE_MARGIN_DP) + 6.0f
        ) + UiTheme.DOCK_HEIGHT_DP + 24.0f;
    }

    public static void trackCallsListState(Object state) {
        if (state != null) sCallsListStateRef = new WeakReference<>(state);
    }

    // -------------------------------------------------------------------------
    // Package-internal helpers shared by GestureController / CallLogController
    // -------------------------------------------------------------------------

    static int getActiveTab() {
        return sActiveTab;
    }

    static ViewGroup getHistoryList() {
        return sHistoryListRef != null ? sHistoryListRef.get() : null;
    }

    static ViewGroup getContactsList() {
        return sContactsListRef != null ? sContactsListRef.get() : null;
    }

    static HeaderAndDockViews.DockActiveCapsuleView getDockCapsule() {
        return sDockCapsuleRef != null ? sDockCapsuleRef.get() : null;
    }

    static HeaderAndDockViews.NativeHeaderView getHeaderView() {
        return sHeaderViewRef != null ? sHeaderViewRef.get() : null;
    }

    static View getAzIndexView() {
        return sAzIndexViewRef != null ? sAzIndexViewRef.get() : null;
    }

    static View getAppBar() {
        return sAppBarRef != null ? sAppBarRef.get() : null;
    }

    static FrameLayout getOverlayHost() {
        return sOverlayHostRef != null ? sOverlayHostRef.get() : null;
    }

    static float getLastBlurScrollKey() {
        return sLastBlurScrollKey;
    }

    /** Force a PreDraw pass + blur rebuild after window focus returns from background. */
    static void requestBlurRebuild() {
        BlurEngine.resetForResume();
        final FrameLayout host = sOverlayHostRef != null ? sOverlayHostRef.get() : null;
        final View frag = sFragRef != null ? sFragRef.get() : null;
        if (frag != null) frag.postInvalidateOnAnimation();
        if (host != null) {
            host.postInvalidateOnAnimation();
            host.postDelayed(new Runnable() {
                @Override
                public void run() {
                    BlurEngine.markDirty(true);
                    if (frag != null) frag.postInvalidateOnAnimation();
                    host.invalidate();
                }
            }, 140L);
        }
    }

    private static Method ensureChildAdapterPosMethod(ViewGroup rv) {
        if (!sChildAdapterPosLookedUp) {
            sChildAdapterPosLookedUp = true;
            try {
                sMethodChildAdapterPos = rv.getClass().getMethod("getChildAdapterPosition", View.class);
            } catch (Throwable ignored) {}
        }
        return sMethodChildAdapterPos;
    }

    static float computeVerticalScrollOffset(ViewGroup rv) {
        if (rv == null || rv.getChildCount() == 0) return 0.0f;
        if (!rv.canScrollVertically(-1)) return 0.0f;
        Method m = ensureChildAdapterPosMethod(rv);
        if (m != null) {
            try {
                int n = rv.getChildCount();
                int padTop = rv.getPaddingTop();
                boolean skippedGoneZero = false;
                for (int i = 0; i < n; i++) {
                    View c = rv.getChildAt(i);
                    if (c == null) continue;
                    int pos = (Integer) m.invoke(rv, c);
                    if (pos < 0) continue;
                    if (pos == 0 && c.getVisibility() == View.GONE && c.getHeight() == 0) {
                        skippedGoneZero = true;
                        continue;
                    }
                    if (pos == 0 || (skippedGoneZero && pos == 1)) {
                        return Math.max(0.0f, padTop - c.getTop());
                    }
                    return 9999.0f;
                }
            } catch (Throwable ignored) {}
        }
        return rv.canScrollVertically(-1) ? 9999.0f : 0.0f;
    }

    /** Monotonic scroll coordinate for blur invalidation and snapshot recapture past item 0. */
    static float computeScrollKey(ViewGroup rv) {
        if (rv == null || rv.getChildCount() == 0) return 0.0f;
        if (!rv.canScrollVertically(-1)) return 0.0f;
        Method m = ensureChildAdapterPosMethod(rv);
        if (m != null) {
            try {
                int n = rv.getChildCount();
                int padTop = rv.getPaddingTop();
                for (int i = 0; i < n; i++) {
                    View c = rv.getChildAt(i);
                    if (c == null) continue;
                    int pos = (Integer) m.invoke(rv, c);
                    if (pos < 0) continue;
                    if (pos == 0 && c.getVisibility() == View.GONE && c.getHeight() == 0) continue;
                    return pos * 2048.0f + (padTop - c.getTop());
                }
            } catch (Throwable ignored) {}
        }
        return computeVerticalScrollOffset(rv);
    }

    static void triggerSearch(Activity act, int tab) {
        if (act == null) return;
        try {
            View bar = act.findViewById(UiTheme.ID_SEARCH_BAR);
            if (bar != null) {
                View hdr = bar.findViewById(UiTheme.ID_MAIN_HEADER_VIEW);
                if (hdr == null) {
                    int hdrId = act.getResources().getIdentifier("main_header_view", "id", act.getPackageName());
                    if (hdrId > 0) hdr = bar.findViewById(hdrId);
                }
                if (hdr != null && hdr.performClick()) return;
                if (bar.performClick()) return;
                if (hdr instanceof ViewGroup) {
                    ViewGroup vg = (ViewGroup) hdr;
                    for (int i = 0; i < vg.getChildCount(); i++) {
                        View c = vg.getChildAt(i);
                        if (c == null || !c.isClickable()) continue;
                        int id = c.getId();
                        if (id == UiTheme.ID_MENU || id == UiTheme.ID_CALL_AVATAR) continue;
                        if (c.performClick()) return;
                    }
                }
            }
            if (tab == UiTheme.TAB_CONTACTS) {
                View inc = act.findViewById(UiTheme.ID_CONTACTS_SEARCH_INC);
                if (inc != null && inc.performClick()) return;
            }
        } catch (Throwable ignored) {}
        try {
            Class<?> cls = Class.forName("com.truecaller.search.global.GlobalSearchResultActivity", false, act.getClassLoader());
            act.startActivity(new Intent(act, cls));
        } catch (Throwable ignored) {}
    }

    // -------------------------------------------------------------------------
    // Setup & single coordinated PreDraw loop
    // -------------------------------------------------------------------------

    public static void setup(final Activity activity) {
        if (activity == null) return;
        try {
            UiTheme.initMetrics(activity);
            configureEdgeToEdge(activity.getWindow());
            GestureController.install(activity);

            View rootView = activity.findViewById(UiTheme.ID_ROOT);
            View contentView = activity.findViewById(android.R.id.content);
            if (!(rootView instanceof ViewGroup) || !(contentView instanceof ViewGroup)) return;
            if (Boolean.TRUE.equals(contentView.getTag(UiTheme.TAG_APPLIED))) return;
            contentView.setTag(UiTheme.TAG_APPLIED, Boolean.TRUE);

            final ViewGroup content = (ViewGroup) contentView;
            final ViewGroup root = (ViewGroup) rootView;
            final View frag = root.findViewById(UiTheme.ID_FRAGMENT_CONTAINER);
            sFragRef = new WeakReference<>(frag);
            final View appBar = root.findViewById(UiTheme.ID_APP_BAR);
            sAppBarRef = new WeakReference<>(appBar);
            final View bottomBar = root.findViewById(UiTheme.ID_BOTTOM_BAR);
            final View fab = root.findViewById(UiTheme.ID_FAB);
            final View floatingGroup = root.findViewById(UiTheme.ID_FLOATING_GROUP);
            final View bottomDivider = root.findViewById(UiTheme.ID_BOTTOM_DIVIDER);
            if (frag == null) return;

            UiTheme.hideView(floatingGroup);
            UiTheme.hideView(bottomDivider);
            UiTheme.enforceFullBleedParents(root);
            ensureMessagesSearchTopMargin(activity, appBar);

            // Dedicated full-screen FrameLayout host on android.R.id.content so
            // Gravity.TOP / BOTTOM / END work identically on every tab regardless
            // of ConstraintLayout / fitsSystemWindows shifts inside root.
            final FrameLayout overlayHost = new FrameLayout(activity);
            overlayHost.setClipChildren(false);
            overlayHost.setClipToPadding(false);
            sOverlayHostRef = new WeakReference<>(overlayHost);
            content.addView(overlayHost, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT
            ));

            // Top & bottom feathered blur backdrops
            final BlurEngine.SeamlessBlurView topBlur = new BlurEngine.SeamlessBlurView(activity, frag, true);
            final BlurEngine.SeamlessBlurView botBlur = new BlurEngine.SeamlessBlurView(activity, frag, false);
            int maxTopH = Math.max(
                UiTheme.topBlurHeight(activity, UiTheme.TAB_CALLS),
                Math.max(UiTheme.topBlurHeight(activity, UiTheme.TAB_CONTACTS), UiTheme.topBlurHeight(activity, UiTheme.TAB_MESSAGES))
            );
            int dockH = UiTheme.dockHeight(activity);
            int dockBM = UiTheme.dockBottomMargin(activity);
            int botBlurH = dockH + dockBM + UiTheme.dp(activity, 18);

            overlayHost.addView(topBlur, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, maxTopH, Gravity.TOP
            ));
            overlayHost.addView(botBlur, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, botBlurH, Gravity.BOTTOM
            ));

            // Floating glass dock pill + active liquid capsule
            int pillL = UiTheme.refPx(activity, UiTheme.REF_DOCK_PILL_L);
            int pillW = UiTheme.refPx(activity, UiTheme.REF_DOCK_PILL_R - UiTheme.REF_DOCK_PILL_L);
            final FrameLayout dockRow = new FrameLayout(activity);
            dockRow.setClipChildren(false);
            dockRow.setClipToPadding(false);

            final BlurEngine.BackdropGlassFrame dockPill = new BlurEngine.BackdropGlassFrame(activity, frag, false, dockH * 0.5f);
            dockPill.setSurface(BlurEngine.SURFACE_DOCK);
            final HeaderAndDockViews.DockActiveCapsuleView capsule = new HeaderAndDockViews.DockActiveCapsuleView(activity);
            sDockCapsuleRef = new WeakReference<>(capsule);
            dockPill.addView(capsule, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT
            ));

            // Bind 3 tap zones aligned identically with DockActiveCapsuleView (0.0px icon offset)
            final HeaderAndDockViews.DockBadgeView msgBadge = new HeaderAndDockViews.DockBadgeView(activity);
            int badgeSz = UiTheme.refPx(activity, 34.0f);
            int pillPad = UiTheme.dp(activity, 4);
            float cellW = (pillW - pillPad * 2) / 3.0f;
            for (int i = 0; i < 3; i++) {
                final int tabIdx = i;
                FrameLayout slot = new FrameLayout(activity);
                slot.setClipChildren(false);
                ImageView icon = new ImageView(activity);
                icon.setTag(UiTheme.TAG_DOCK_ICON_STATE, i);
                int isz = UiTheme.refPx(activity, 48.0f);
                slot.addView(icon, new FrameLayout.LayoutParams(isz, isz, Gravity.CENTER));
                if (i == UiTheme.TAB_MESSAGES) {
                    FrameLayout.LayoutParams blp = new FrameLayout.LayoutParams(badgeSz, badgeSz, Gravity.CENTER);
                    blp.leftMargin = UiTheme.refPx(activity, 40.0f);
                    blp.bottomMargin = UiTheme.refPx(activity, 34.0f);
                    slot.addView(msgBadge, blp);
                }
                slot.setOnClickListener(new View.OnClickListener() {
                    @Override public void onClick(View v) { GestureController.switchToDockTab(activity, tabIdx); }
                });
                int slotL = pillPad + Math.round(cellW * i);
                int slotR = pillPad + Math.round(cellW * (i + 1));
                FrameLayout.LayoutParams slp = new FrameLayout.LayoutParams(
                    slotR - slotL, ViewGroup.LayoutParams.MATCH_PARENT, Gravity.START | Gravity.CENTER_VERTICAL
                );
                slp.leftMargin = slotL;
                dockPill.addView(slot, slp);
            }
            FrameLayout.LayoutParams pillLp = new FrameLayout.LayoutParams(pillW, dockH, Gravity.START | Gravity.BOTTOM);
            pillLp.leftMargin = pillL;
            pillLp.bottomMargin = dockBM;
            dockRow.addView(dockPill, pillLp);

            // Hide original BottomBar visually while keeping it functional for TruecallerInit
            if (bottomBar != null) {
                bottomBar.setAlpha(0.0f);
                bottomBar.setTranslationY(UiTheme.dp(activity, 400));
            }

            // Re-anchor dialer FAB inside an unclipped container skinned by ColorOsPhysics (green disc + glow)
            final BlurEngine.BackdropGlassFrame fabRing = new BlurEngine.BackdropGlassFrame(activity, frag, true, dockH * 0.5f);
            fabRing.setSkipGlass(true);
            if (fab != null) {
                if (fab.getParent() instanceof ViewGroup) ((ViewGroup) fab.getParent()).removeView(fab);
                fab.setElevation(0.0f);
                fab.setTranslationX(0.0f);
                fab.setTranslationY(0.0f);
                fab.setTranslationZ(0.0f);
                fab.setScaleX(1.0f);
                fab.setScaleY(1.0f);
                fab.setStateListAnimator(null);
                invokeIfExists(fab, "setCustomSize", new Class[]{int.class}, new Object[]{dockH});
                invokeIfExists(fab, "setCompatElevation", new Class[]{float.class}, new Object[]{0.0f});
                invokeIfExists(fab, "setEnsureMinTouchTargetSize", new Class[]{boolean.class}, new Object[]{false});
                invokeIfExists(fab, "setBackgroundTintList", new Class[]{ColorStateList.class}, new Object[]{ColorStateList.valueOf(0)});
                invokeIfExists(fab, "setRippleColor", new Class[]{int.class}, new Object[]{0});
                invokeIfExists(fab, "setImageTintList", new Class[]{ColorStateList.class}, new Object[]{ColorStateList.valueOf(0xFFFFFFFF)});
                fab.setBackgroundColor(0);
                if (fab instanceof ImageView) {
                    ((ImageView) fab).setScaleType(ImageView.ScaleType.CENTER_INSIDE);
                }
                fabRing.addView(fab, new FrameLayout.LayoutParams(dockH, dockH, Gravity.CENTER));
                FrameLayout.LayoutParams flp = new FrameLayout.LayoutParams(dockH, dockH, Gravity.END | Gravity.BOTTOM);
                flp.rightMargin = UiTheme.refPx(activity, UiTheme.REF_DOCK_FAB_R_MARGIN);
                flp.bottomMargin = dockBM;
                dockRow.addView(fabRing, flp);
            }

            overlayHost.addView(dockRow, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT
            ));

            if (fab != null) {
                ColorOsPhysics.attach(dockPill, fabRing, fab);
            } else {
                ColorOsPhysics.attach(dockPill, fabRing);
            }
            ensureDialerMergeHook(activity);

            // Collapsing native header & Contacts A-Z rail
            final HeaderAndDockViews.NativeHeaderView header = new HeaderAndDockViews.NativeHeaderView(activity, frag);
            sHeaderViewRef = new WeakReference<>(header);
            overlayHost.addView(header, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, maxTopH, Gravity.TOP
            ));

            final HeaderAndDockViews.AzIndexView az = new HeaderAndDockViews.AzIndexView(activity);
            sAzIndexViewRef = new WeakReference<View>(az);
            int azW = UiTheme.refPx(activity, 48.0f);
            int azTop = UiTheme.headerExpandedBottom(activity, UiTheme.TAB_CONTACTS);
            int azH = Math.max(UiTheme.dp(activity, 200), UiTheme.sScreenHeightPx - azTop - dockH - dockBM - UiTheme.dp(activity, 24));
            FrameLayout.LayoutParams azLp = new FrameLayout.LayoutParams(azW, azH, Gravity.END | Gravity.TOP);
            azLp.topMargin = azTop;
            azLp.rightMargin = UiTheme.dp(activity, 2);
            az.setVisibility(View.GONE);
            overlayHost.addView(az, azLp);

            ensureZOrder(topBlur, header, botBlur, dockRow, az);

            // Single clean coordinated PreDraw listener (zero unconditional invalidate!)
            content.getViewTreeObserver().addOnPreDrawListener(new ViewTreeObserver.OnPreDrawListener() {
                private int lastTab = -1;
                private int tick;

                @Override
                public boolean onPreDraw() {
                    if (BlurEngine.isInBlurDraw()) return true;
                    UiTheme.hideView(floatingGroup);
                    UiTheme.hideView(bottomDivider);
                    boolean skipFrame = false;
                    if (content.getPaddingTop() != 0 || content.getPaddingBottom() != 0) {
                        content.setPadding(content.getPaddingLeft(), 0, content.getPaddingRight(), 0);
                        BlurEngine.markDirty(true);
                        skipFrame = true;
                    }
                    int contentH = content.getHeight();
                    int rootH = root.getHeight();
                    boolean insetShifted = root.getTop() > 0 || root.getPaddingTop() > 0
                        || frag.getTop() > 0
                        || (contentH > 0 && rootH > 0 && rootH < contentH)
                        || (rootH > 0 && frag.getHeight() > 0 && frag.getHeight() < rootH);
                    if (insetShifted) {
                        configureEdgeToEdge(activity.getWindow());
                        if (UiTheme.enforceFullBleedParents(root)) {
                            BlurEngine.markDirty(true);
                            skipFrame = true;
                        }
                    }
                    if (ensureMessagesSearchTopMargin(activity, appBar)) {
                        skipFrame = true;
                    }
                    if (fab != null && (fab.getTranslationY() != 0.0f || fab.getTranslationX() != 0.0f)) {
                        fab.setTranslationX(0.0f);
                        fab.setTranslationY(0.0f);
                    }

                    int tab = GestureController.readLiveTab(activity);
                    boolean tabChanged = (tab != lastTab);
                    if (tabChanged || (tick++ % 24 == 0)) {
                        msgBadge.setCount(readMessagesBadgeCount(bottomBar));
                    }
                    if (tabChanged) {
                        int prevTab = lastTab;
                        lastTab = tab;
                        sActiveTab = tab;
                        header.setTab(tab);
                        capsule.setActiveTab(tab, prevTab != -1);
                        updateDockIcons(dockPill, tab);
                        az.setVisibility(tab == UiTheme.TAB_CONTACTS ? View.VISIBLE : View.GONE);
                        az.setTranslationX(0.0f);
                        frag.animate().cancel();
                        frag.setTranslationX(0.0f);
                        frag.setAlpha(1.0f);
                        if (appBar != null) {
                            appBar.setTranslationX(0.0f);
                            appBar.setVisibility(tab == UiTheme.TAB_MESSAGES ? View.VISIBLE : View.GONE);
                        }
                        if (tab == UiTheme.TAB_CONTACTS) {
                            if (prepareContactsList(activity, frag)) skipFrame = true;
                        } else if (tab == UiTheme.TAB_CALLS) {
                            if (prepareCallsList(activity, frag)) skipFrame = true;
                        }
                        BlurEngine.markDirty(true);
                    }

                    // Keep live list references fresh & read current scroll
                    ViewGroup activeList = null;
                    float scrollPx = 0.0f;
                    if (tab == UiTheme.TAB_CALLS) {
                        View hl = frag.findViewById(UiTheme.ID_HISTORY_LIST);
                        if (hl instanceof ViewGroup) {
                            activeList = (ViewGroup) hl;
                            sHistoryListRef = new WeakReference<>(activeList);
                            scrollPx = computeVerticalScrollOffset(activeList);
                            sCallsScrollPx = scrollPx;
                        } else {
                            scrollPx = readCallsLazyScrollPx();
                            sCallsScrollPx = scrollPx;
                        }
                    } else if (tab == UiTheme.TAB_CONTACTS) {
                        View cl = frag.findViewById(UiTheme.ID_CONTACTS_LIST);
                        if (cl instanceof ViewGroup) {
                            activeList = (ViewGroup) cl;
                            sContactsListRef = new WeakReference<>(activeList);
                            boolean parentOffset = (activeList.getParent() instanceof View) && ((View) activeList.getParent()).getTop() > 0;
                            if (tabChanged || parentOffset || tick % 16 == 0) {
                                if (prepareContactsList(activity, frag)) skipFrame = true;
                                hideContactsSafeBanner(activeList);
                            }
                            styleContactsRows(activity, activeList);
                            scrollPx = computeVerticalScrollOffset(activeList);
                            sContactsScrollPx = scrollPx;
                        }
                    }

                    if (skipFrame) {
                        return false;
                    }

                    float scrollKey = activeList != null ? computeScrollKey(activeList) : scrollPx;
                    sLastBlurScrollKey = scrollKey;

                    // Collapse header & top blur height smoothly (translation/scale only)
                    if (tab == UiTheme.TAB_CALLS || tab == UiTheme.TAB_CONTACTS) {
                        float p = header.updateForScroll(tab, scrollPx, activeList);
                        int expB = UiTheme.topBlurHeight(activity, tab);
                        int colB = UiTheme.headerBtnTop(activity) + UiTheme.refPx(activity, UiTheme.REF_HEADER_BTN_SIZE) + UiTheme.refPx(activity, 68.0f);
                        topBlur.setVisibleHeight(Math.round(expB + (colB - expB) * p));
                    } else {
                        topBlur.setVisibleHeight(UiTheme.topBlurHeight(activity, UiTheme.TAB_MESSAGES));
                    }

                    // Dirty-driven blur refresh & glass invalidation ONLY when something changed
                    float listTy = activeList != null ? activeList.getTranslationY() : 0.0f;
                    long now = System.nanoTime();
                    if (tabChanged || BlurEngine.shouldRefresh(tab, frag, scrollKey, listTy, now)) {
                        BlurEngine.refreshSnapshot(frag, null, tab, scrollKey, listTy, tabChanged);
                        topBlur.invalidate();
                        botBlur.invalidate();
                        dockPill.invalidate();
                        if (fabRing.getVisibility() == View.VISIBLE) fabRing.invalidate();
                        if (header.getVisibility() == View.VISIBLE) header.invalidateGlass();
                    }
                    return true;
                }
            });
        } catch (Throwable ignored) {}
    }

    private static void configureEdgeToEdge(Window w) {
        if (w == null) return;
        try {
            if (Build.VERSION.SDK_INT >= 30) {
                w.setDecorFitsSystemWindows(false);
            }
            w.setStatusBarColor(Color.TRANSPARENT);
            w.setNavigationBarColor(Color.TRANSPARENT);
            if (Build.VERSION.SDK_INT >= 29) {
                w.setStatusBarContrastEnforced(false);
                w.setNavigationBarContrastEnforced(false);
            }
        } catch (Throwable ignored) {}
    }

    private static void ensureZOrder(View topBlur, View header, View botBlur, View dockRow, View az) {
        topBlur.bringToFront();
        header.bringToFront();
        botBlur.bringToFront();
        dockRow.bringToFront();
        az.bringToFront();
    }

    private static boolean sDialerLifecycleHooked;

    private static void ensureDialerMergeHook(Activity activity) {
        if (sDialerLifecycleHooked || activity == null) return;
        android.app.Application app = activity.getApplication();
        if (app == null) return;
        sDialerLifecycleHooked = true;
        app.registerActivityLifecycleCallbacks(new android.app.Application.ActivityLifecycleCallbacks() {
            private static final String DIALER_CLS = "com.truecaller.dialer.ui.DialerActivity";
            @Override public void onActivityCreated(Activity a, android.os.Bundle b) {}
            @Override public void onActivityStarted(Activity a) {
                if (DIALER_CLS.equals(a.getClass().getName())) ColorOsPhysics.setMerged(true);
            }
            @Override public void onActivityResumed(Activity a) {
                if (DIALER_CLS.equals(a.getClass().getName())) ColorOsPhysics.setMerged(true);
            }
            @Override public void onActivityPaused(Activity a) {
                if (DIALER_CLS.equals(a.getClass().getName())) ColorOsPhysics.setMerged(false);
            }
            @Override public void onActivityStopped(Activity a) {
                if (DIALER_CLS.equals(a.getClass().getName())) ColorOsPhysics.setMerged(false);
            }
            @Override public void onActivitySaveInstanceState(Activity a, android.os.Bundle b) {}
            @Override public void onActivityDestroyed(Activity a) {
                if (DIALER_CLS.equals(a.getClass().getName())) ColorOsPhysics.setMerged(false);
            }
        });
    }

    private static void updateDockIcons(ViewGroup dockPill, int activeTab) {
        for (int i = 0; i < dockPill.getChildCount(); i++) {
            View child = dockPill.getChildAt(i);
            if (!(child instanceof ViewGroup)) continue;
            ViewGroup slot = (ViewGroup) child;
            for (int j = 0; j < slot.getChildCount(); j++) {
                View inner = slot.getChildAt(j);
                if (inner instanceof ImageView && inner.getTag(UiTheme.TAG_DOCK_ICON_STATE) instanceof Integer) {
                    int tab = (Integer) inner.getTag(UiTheme.TAG_DOCK_ICON_STATE);
                    boolean sel = (tab == activeTab);
                    int col = sel ? 0xFFFFFFFF : 0xB8FFFFFF;
                    ((ImageView) inner).setImageDrawable(new HeaderAndDockViews.DockTabIconDrawable(tab, sel, col));
                }
            }
        }
    }

    private static boolean ensureMessagesSearchTopMargin(Activity act, View appBar) {
        if (act == null || appBar == null) return false;
        View sb = appBar.findViewById(UiTheme.ID_SEARCH_BAR);
        if (sb != null && sb.getLayoutParams() instanceof ViewGroup.MarginLayoutParams) {
            ViewGroup.MarginLayoutParams mlp = (ViewGroup.MarginLayoutParams) sb.getLayoutParams();
            int targetTop = UiTheme.sStatusBarPx + UiTheme.dp(act, 8);
            if (mlp.topMargin < targetTop) {
                mlp.topMargin = targetTop;
                sb.setLayoutParams(mlp);
                return true;
            }
        }
        return false;
    }

    private static boolean prepareCallsList(Activity act, View frag) {
        View hl = frag.findViewById(UiTheme.ID_HISTORY_LIST);
        if (!(hl instanceof ViewGroup)) return false;
        ViewGroup rv = (ViewGroup) hl;
        sHistoryListRef = new WeakReference<>(rv);
        boolean changed = false;
        int topPad = UiTheme.headerExpandedBottom(act, UiTheme.TAB_CALLS);
        int botPad = UiTheme.dockTotalReserve(act);
        if (rv.getPaddingTop() != topPad || rv.getPaddingBottom() != botPad) {
            rv.setPadding(0, topPad, 0, botPad);
            rv.setClipToPadding(false);
            changed = true;
        }
        if (rv.getClipChildren()) rv.setClipChildren(false);
        if (rv.getParent() instanceof ViewGroup) {
            ViewGroup p = (ViewGroup) rv.getParent();
            if (p.getClipChildren()) p.setClipChildren(false);
            if (p.getClipToPadding()) p.setClipToPadding(false);
        }
        return changed;
    }

    private static int readMessagesBadgeCount(View bottomBar) {
        if (bottomBar == null) return 0;
        try {
            int itemId = UiTheme.ID_MENU_ITEM_MESSAGES;
            try {
                Object menuObj = bottomBar.getClass().getMethod("getMenu").invoke(bottomBar);
                if (menuObj instanceof Menu && ((Menu) menuObj).size() > 1) {
                    itemId = ((Menu) menuObj).getItem(1).getItemId();
                }
            } catch (Throwable ignored) {}
            Object badge = bottomBar.getClass().getMethod("getBadge", int.class).invoke(bottomBar, itemId);
            if (badge == null) return 0;
            boolean vis = (Boolean) badge.getClass().getMethod("isVisible").invoke(badge);
            if (!vis) return 0;
            int n = (Integer) badge.getClass().getMethod("getNumber").invoke(badge);
            return n > 0 ? n : 1;
        } catch (Throwable ignored) {
            return 0;
        }
    }

    private static void hideContactsSafeBanner(ViewGroup rv) {
        boolean hidNow = false;
        int n = Math.min(rv.getChildCount(), 4);
        for (int i = 0; i < n; i++) {
            View child = rv.getChildAt(i);
            if (child == null || child.getVisibility() == View.GONE) continue;
            if (containsSafeBannerText(child)) {
                child.setVisibility(View.GONE);
                ViewGroup.LayoutParams lp = child.getLayoutParams();
                if (lp != null && lp.height != 0) {
                    lp.height = 0;
                    child.setLayoutParams(lp);
                }
                hidNow = true;
            }
        }
        if (hidNow && !sSafeBannerResetDone) {
            sSafeBannerResetDone = true;
            try {
                rv.getClass().getMethod("scrollToPosition", int.class).invoke(rv, 0);
            } catch (Throwable ignored) {}
        }
    }

    private static boolean containsSafeBannerText(View v) {
        if (v instanceof TextView) {
            CharSequence t = ((TextView) v).getText();
            if (t != null && t.toString().toLowerCase().contains("contacts are safe")) return true;
        }
        if (v instanceof ViewGroup) {
            ViewGroup vg = (ViewGroup) v;
            int n = Math.min(vg.getChildCount(), 6);
            for (int i = 0; i < n; i++) {
                if (containsSafeBannerText(vg.getChildAt(i))) return true;
            }
        }
        return false;
    }

    private static void styleContactsRows(Activity act, ViewGroup rv) {
        if (act == null || rv == null) return;
        boolean dark = UiTheme.isDark(act);
        int divCol = dark ? 0x26FFFFFF : 0x18000000;
        int divLeft = UiTheme.refPx(act, UiTheme.REF_DIVIDER_LEFT);
        int rightMargin = Math.max(0, UiTheme.sScreenWidthPx - UiTheme.refPx(act, UiTheme.REF_DIVIDER_RIGHT_AZ));
        int n = rv.getChildCount();
        for (int i = 0; i < n; i++) {
            View child = rv.getChildAt(i);
            if (child == null || child.getVisibility() == View.GONE) continue;
            if (Boolean.TRUE.equals(child.getTag(UiTheme.TAG_ROW_STYLED))) continue;
            // Only add hairline dividers to real contact rows (those with an avatar)
            View avatar = child.findViewById(UiTheme.ID_CALL_AVATAR);
            if (avatar == null) continue;
            child.setTag(UiTheme.TAG_ROW_STYLED, Boolean.TRUE);
            int avatarBox = UiTheme.refPx(act, UiTheme.REF_AVATAR_BOX);
            int avatarLeft = UiTheme.refPx(act, UiTheme.REF_AVATAR_BOX_LEFT);
            ViewGroup.LayoutParams alp = avatar.getLayoutParams();
            if (alp != null && (alp.width != avatarBox || alp.height != avatarBox)) {
                alp.width = avatarBox;
                alp.height = avatarBox;
                if (alp instanceof ViewGroup.MarginLayoutParams) {
                    ViewGroup.MarginLayoutParams mlp = (ViewGroup.MarginLayoutParams) alp;
                    mlp.leftMargin = avatarLeft;
                    mlp.setMarginStart(avatarLeft);
                }
                avatar.setLayoutParams(alp);
            }
            View titleV = child.findViewById(UiTheme.ID_CALL_TITLE);
            if (titleV instanceof TextView) {
                TextView tv = (TextView) titleV;
                tv.setTextColor(dark ? 0xFFF1F1F1 : 0xFF14161A);
                tv.setTypeface(UiTheme.font(500));
                tv.setTextSize(android.util.TypedValue.COMPLEX_UNIT_PX, UiTheme.refPx(act, 40.5f));
            }
            View subV = child.findViewById(UiTheme.ID_CALL_SUBTITLE);
            if (subV instanceof TextView) {
                TextView stv = (TextView) subV;
                stv.setTextColor(dark ? 0xFF959595 : 0xFF5C6370);
                stv.setTextSize(android.util.TypedValue.COMPLEX_UNIT_PX, UiTheme.refPx(act, 33.5f));
            }
            Drawable div = new HeaderAndDockViews.NativeRowDividerDrawable(divLeft, rightMargin, divCol);
            try {
                child.setBackground(new RippleDrawable(
                    ColorStateList.valueOf(dark ? 0x26FFFFFF : 0x18000000),
                    div,
                    new ColorDrawable(Color.WHITE)
                ));
            } catch (Throwable ignored) {
                child.setBackground(div);
            }
        }
    }

    private static void invokeIfExists(Object target, String name, Class<?>[] types, Object[] args) {
        try {
            target.getClass().getMethod(name, types).invoke(target, args);
        } catch (Throwable ignored) {}
    }

    private static boolean prepareContactsList(Activity act, View frag) {
        View cl = frag.findViewById(UiTheme.ID_CONTACTS_LIST);
        if (!(cl instanceof ViewGroup)) return false;
        ViewGroup rv = (ViewGroup) cl;
        sContactsListRef = new WeakReference<>(rv);
        if (GestureController.sOverscrollActive) return false;

        // Walk up to frag: strip AppBarLayout$ScrollingViewBehavior and clear clipping so
        // scrolled contact rows pass all the way behind the Contacts header blur (y=0).
        boolean changedLayout = false;
        View cur = rv;
        while (cur != null && cur != frag) {
            if (cur instanceof ViewGroup) {
                ViewGroup vg = (ViewGroup) cur;
                if (vg.getClipChildren()) vg.setClipChildren(false);
                if (vg.getClipToPadding()) vg.setClipToPadding(false);
                // Hide Contacts' own AppBar/Toolbar/FastScroller (not CALLSFavorite's)
                if (cur.getParent() == frag) {
                    UiTheme.hideView(vg.findViewById(UiTheme.ID_CONTACTS_APPBAR));
                    UiTheme.hideView(vg.findViewById(UiTheme.ID_CONTACTS_TOOLBAR));
                    UiTheme.hideView(vg.findViewById(UiTheme.ID_CONTACTS_TOOLBAR_DIV));
                    UiTheme.hideView(vg.findViewById(UiTheme.ID_CONTACTS_FASTSCROLL));
                    ViewGroup.LayoutParams flp = vg.getLayoutParams();
                    if (flp != null && flp.height != ViewGroup.LayoutParams.MATCH_PARENT) {
                        flp.height = ViewGroup.LayoutParams.MATCH_PARENT;
                        vg.setLayoutParams(flp);
                        changedLayout = true;
                    }
                }
            }
            if (UiTheme.removeAppBarScrollingBehavior(cur)) {
                cur.setTranslationY(0.0f);
                changedLayout = true;
            }
            if (cur.getParent() instanceof View) cur = (View) cur.getParent();
            else break;
        }
        if (frag instanceof ViewGroup) {
            ViewGroup fg = (ViewGroup) frag;
            if (fg.getClipChildren()) fg.setClipChildren(false);
            if (fg.getClipToPadding()) fg.setClipToPadding(false);
        }
        if (changedLayout) {
            rv.requestLayout();
            if (rv.getParent() instanceof View) ((View) rv.getParent()).requestLayout();
            BlurEngine.markDirty(true);
        }
        rv.setClipToPadding(false);

        int[] loc = new int[2];
        rv.getLocationOnScreen(loc);
        int baseTop = Math.max(0, Math.round(loc[1] - rv.getTranslationY()));
        int topPad = Math.max(0, UiTheme.headerExpandedBottom(act, UiTheme.TAB_CONTACTS) - baseTop);
        int botPad = UiTheme.dockTotalReserve(act);
        if (rv.getPaddingTop() != topPad || rv.getPaddingBottom() != botPad) {
            rv.setPadding(0, topPad, 0, botPad);
            rv.setClipToPadding(false);
            BlurEngine.markDirty(true);
            changedLayout = true;
        }
        return changedLayout;
    }

    private static float readCallsLazyScrollPx() {
        Object state = sCallsListStateRef != null ? sCallsListStateRef.get() : null;
        if (state == null) return sCallsScrollPx;
        try {
            if (!sLazyLookedUp) {
                sLazyLookedUp = true;
                sFldLazyPos = state.getClass().getField("e");
                Class<?> posType = sFldLazyPos.getType();
                sFldLazyIdx = posType.getField("b");
                sFldLazyOff = posType.getField("c");
                sMethodStateInt = sFldLazyIdx.getType().getMethod("g");
            }
            Object pos = sFldLazyPos.get(state);
            if (pos != null) {
                int idx = (Integer) sMethodStateInt.invoke(sFldLazyIdx.get(pos));
                int off = (Integer) sMethodStateInt.invoke(sFldLazyOff.get(pos));
                if (idx > 0) return 1000.0f;
                return Math.max(0.0f, off);
            }
        } catch (Throwable ignored) {}
        return sCallsScrollPx;
    }
}
