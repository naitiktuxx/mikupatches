package com.miku.tc;

import android.app.Activity;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PixelFormat;
import android.graphics.Rect;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.RippleDrawable;
import android.content.res.ColorStateList;
import android.util.Log;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.Menu;
import android.view.MenuItem;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;

import java.lang.ref.WeakReference;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.List;

/**
 * Clean frosted-glass popup menu replacement for AppCompat PopupMenu across Truecaller,
 * plus Favorites and Profile shortcuts in the overflow menu.
 */
final class GlassPopupMenu {
    private static WeakReference<View> sHeaderMoreAnchorRef;
    private static WeakReference<FrameLayout> sActiveOverlayRef;
    private static WeakReference<BlurEngine.BackdropGlassFrame> sActiveCardRef;
    private static ColorOsPhysics.TouchMotionController sActiveCardMotion;
    private static ColorOsPhysics.Spring sActiveScaleSpring;
    private static ColorOsPhysics.Spring sActiveAlphaSpring;
    private static SlidingHighlightDrawable sActiveHighlight;
    private static ArrayList<RowHolder> sActiveRows;
    private static int sActiveHoveredIdx = -1;
    private static boolean sActiveStretching;
    private static boolean sClosing;
    private static View sActivePostTarget;
    private static Runnable sActiveDismissCb;

    private GlassPopupMenu() {}

    static boolean isShowing() {
        FrameLayout f = sActiveOverlayRef != null ? sActiveOverlayRef.get() : null;
        return f != null && f.isAttachedToWindow() && !sClosing;
    }

    static boolean dismissIfShowing() {
        if (!isShowing()) return false;
        dismissActive();
        return true;
    }

    private static void removeOverlayImmediate() {
        final FrameLayout overlay = sActiveOverlayRef != null ? sActiveOverlayRef.get() : null;
        Runnable cb = sActiveDismissCb;
        sActiveOverlayRef = null;
        sActiveCardRef = null;
        sActiveCardMotion = null;
        sActiveScaleSpring = null;
        sActiveAlphaSpring = null;
        sActiveHighlight = null;
        sActiveRows = null;
        sActiveHoveredIdx = -1;
        sActiveStretching = false;
        sClosing = false;
        sActivePostTarget = null;
        sActiveDismissCb = null;
        if (overlay != null && overlay.getParent() instanceof ViewGroup) {
            ((ViewGroup) overlay.getParent()).removeView(overlay);
        }
        if (cb != null) {
            try { cb.run(); } catch (Throwable ignored) {}
        }
    }

    /** Stock BasePopupMenuAnimationController close spring (scale r=0.30, alpha r=0.25, b=0.0). */
    private static void dismissActive() {
        if (sClosing) return;
        final FrameLayout overlay = sActiveOverlayRef != null ? sActiveOverlayRef.get() : null;
        final BlurEngine.BackdropGlassFrame card = sActiveCardRef != null ? sActiveCardRef.get() : null;
        if (overlay == null || card == null || sActiveScaleSpring == null || sActiveAlphaSpring == null) {
            removeOverlayImmediate();
            return;
        }
        sClosing = true;
        sActiveHoveredIdx = -1;
        if (sActiveHighlight != null) sActiveHighlight.hide();
        overlay.setClickable(false);
        sActiveScaleSpring.tuneResponseBounce(0.30f, 0.0f);
        sActiveAlphaSpring.tuneResponseBounce(0.25f, 0.0f);
        sActiveScaleSpring.to(0.0f);
        sActiveAlphaSpring.to(0.0f);
    }

    private static void applyCardTransform(BlurEngine.BackdropGlassFrame card, int width) {
        float sc = sActiveScaleSpring != null ? Math.max(0.0f, sActiveScaleSpring.x) : 1.0f;
        float al = sActiveAlphaSpring != null ? Math.max(0.0f, Math.min(1.0f, sActiveAlphaSpring.x)) : 1.0f;
        if (sActiveCardMotion != null) {
            sActiveCardMotion.applyTo(card, sc, 0.0f, al);
        } else {
            card.setScaleX(sc);
            card.setScaleY(sc);
            card.setAlpha(al);
        }
        // Keep anchor pivot locked to top-right near three-dot button during open/close pop
        if (sClosing || (sActiveScaleSpring != null && Math.abs(1.0f - sc) > 0.02f && !sActiveStretching)) {
            card.setPivotX(width - UiTheme.dp(card.getContext(), 24));
            card.setPivotY(0.0f);
        }
        card.invalidate();
        if (sClosing && (al <= 0.02f || sc <= 0.04f)) {
            removeOverlayImmediate();
        }
    }

    private static int rowIndexAt(float rawX, float rawY) {
        ArrayList<RowHolder> rows = sActiveRows;
        BlurEngine.BackdropGlassFrame card = sActiveCardRef != null ? sActiveCardRef.get() : null;
        if (rows == null || card == null) return -1;
        float sx = Math.max(0.01f, card.getScaleX());
        float sy = Math.max(0.01f, card.getScaleY());
        int[] cLoc = new int[2];
        card.getLocationOnScreen(cLoc);
        if (rawX < cLoc[0] || rawX > cLoc[0] + card.getWidth() * sx
                || rawY < cLoc[1] || rawY > cLoc[1] + card.getHeight() * sy) {
            return -1;
        }
        int[] rLoc = new int[2];
        for (int i = 0; i < rows.size(); i++) {
            RowHolder rh = rows.get(i);
            View rv = rh.view;
            rv.getLocationOnScreen(rLoc);
            if (rawX >= rLoc[0] && rawX < rLoc[0] + rv.getWidth() * sx
                    && rawY >= rLoc[1] && rawY < rLoc[1] + rv.getHeight() * sy) {
                return i;
            }
        }
        return -1;
    }

    private static void setHoveredRow(int idx) {
        if (sActiveHoveredIdx == idx) return;
        sActiveHoveredIdx = idx;
        SlidingHighlightDrawable hl = sActiveHighlight;
        ArrayList<RowHolder> rows = sActiveRows;
        if (hl == null) return;
        if (idx >= 0 && rows != null && idx < rows.size()) {
            View rv = rows.get(idx).view;
            hl.moveTo(rv.getTop(), rv.getHeight());
        } else {
            hl.hide();
        }
    }

    private static void fireRow(int idx) {
        ArrayList<RowHolder> rows = sActiveRows;
        if (rows == null || idx < 0 || idx >= rows.size()) return;
        final Runnable action = rows.get(idx).action;
        final View postTarget = sActivePostTarget;
        dismissActive();
        if (action != null) {
            if (postTarget != null) postTarget.post(action);
            else action.run();
        }
    }

    private static void handleCardPointer(MotionEvent ev) {
        BlurEngine.BackdropGlassFrame card = sActiveCardRef != null ? sActiveCardRef.get() : null;
        if (card == null || card.getWidth() <= 0 || card.getHeight() <= 0) return;
        float rawX = ev.getRawX();
        float rawY = ev.getRawY();
        int[] loc = new int[2];
        if (card.getParent() instanceof View) {
            ((View) card.getParent()).getLocationOnScreen(loc);
            loc[0] += card.getLeft();
            loc[1] += card.getTop();
        } else {
            card.getLocationOnScreen(loc);
        }
        float left = loc[0];
        float top = loc[1];
        float right = left + card.getWidth();
        float bottom = top + card.getHeight();
        boolean inside = rawX >= left && rawX <= right && rawY >= top && rawY <= bottom;
        BlurEngine.SurfaceSpotlightDrawable spot = card.getSpotlight();

        // Rubber-band stretch unconditionally (matches stock COUIPopupTouchMotionAnimator:
        // dragging anywhere inside the middle of the menu stretches it smoothly too).
        if (sActiveCardMotion != null) {
            card.animate().cancel();
            if (!sActiveStretching) {
                sActiveStretching = true;
                MotionEvent down = MotionEvent.obtain(
                        ev.getDownTime(), ev.getEventTime(), MotionEvent.ACTION_DOWN, rawX, rawY, 0);
                sActiveCardMotion.onTouch(down);
                down.recycle();
            } else {
                sActiveCardMotion.onTouch(ev);
            }
        }

        if (spot != null) {
            if (inside) {
                float sx = Math.max(0.01f, card.getScaleX());
                float sy = Math.max(0.01f, card.getScaleY());
                float px = card.getPivotX();
                float py = card.getPivotY();
                float lx = px + (rawX - left - card.getTranslationX() - px) / sx;
                float ly = py + (rawY - top - card.getTranslationY() - py) / sy;
                spot.setBounds(0, 0, card.getWidth(), card.getHeight());
                spot.setActivePoint(lx, ly, true);
            } else {
                spot.setActivePoint(rawX - left, rawY - top, false);
            }
        }
        setHoveredRow(rowIndexAt(rawX, rawY));
    }

    private static void releaseCardFeedback(MotionEvent ev) {
        setHoveredRow(-1);
        BlurEngine.BackdropGlassFrame card = sActiveCardRef != null ? sActiveCardRef.get() : null;
        if (card != null && card.getSpotlight() != null) {
            card.getSpotlight().setActivePoint(0, 0, false);
        }
        if (sActiveStretching && sActiveCardMotion != null) {
            MotionEvent rel = MotionEvent.obtain(ev);
            rel.setAction(ev.getActionMasked() == MotionEvent.ACTION_CANCEL ? MotionEvent.ACTION_CANCEL : MotionEvent.ACTION_UP);
            sActiveCardMotion.onTouch(rel);
            rel.recycle();
            sActiveStretching = false;
        }
    }

    static void setHeaderMoreAnchor(View v) {
        if (v != null) sHeaderMoreAnchorRef = new WeakReference<>(v);
    }

    static void addFavoritesMenuItem(Context ctx, Menu menu) {
        if (ctx == null || menu == null) return;
        try {
            final Activity act = UiTheme.unwrapActivity(ctx);
            if (act == null || !"com.truecaller.ui.TruecallerInit".equals(act.getClass().getName())) return;
            int tint = UiTheme.isDark(act) ? 0xFFE3E5EA : 0xFF1F2329;
            if (menu.findItem(UiTheme.ID_MENU_FAVORITES) == null) {
                MenuItem fav = menu.add(0, UiTheme.ID_MENU_FAVORITES, 0, "Favorites");
                try {
                    Drawable d = act.getDrawable(UiTheme.DRAWABLE_HEART_OUTLINE);
                    if (d != null) {
                        Drawable m = d.mutate();
                        m.setTint(tint);
                        fav.setIcon(m);
                    }
                } catch (Throwable ignored) {}
                fav.setOnMenuItemClickListener(new MenuItem.OnMenuItemClickListener() {
                    @Override
                    public boolean onMenuItemClick(MenuItem item) {
                        return openFavoritesTab(act);
                    }
                });
            }
            if (menu.findItem(UiTheme.ID_MENU_PROFILE) == null) {
                MenuItem prof = menu.add(0, UiTheme.ID_MENU_PROFILE, 1, "Profile");
                prof.setIcon(new HeaderAndDockViews.ProfileCircleDrawable(tint));
                prof.setOnMenuItemClickListener(new MenuItem.OnMenuItemClickListener() {
                    @Override
                    public boolean onMenuItemClick(MenuItem item) {
                        return openProfile(act);
                    }
                });
            }
        } catch (Throwable t) {
            Log.e(UiTheme.TAG, "addFavoritesMenuItem failed", t);
        }
    }

    static boolean openFavoritesTab(Activity act) {
        if (act == null) return false;
        try {
            ClassLoader cl = act.getClassLoader();
            Class<?> btnCls = Class.forName("com.truecaller.bottombar.BottomBarButtonType", false, cl);
            Class<?> tabCls = Class.forName("com.truecaller.floatingtoolbar.api.CallHistoryTab$Type", false, cl);
            act.getClass().getMethod("Y0", btnCls, tabCls).invoke(
                act,
                btnCls.getField("CALLS").get(null),
                tabCls.getField("Favorite").get(null)
            );
            return true;
        } catch (Throwable t) {
            Log.e(UiTheme.TAG, "openFavoritesTab failed", t);
            return false;
        }
    }

    static boolean openProfile(Activity act) {
        if (act == null) return false;
        try {
            Class<?> cls = Class.forName("com.truecaller.ui.y1", false, act.getClassLoader());
            Object r = cls.getConstructor(act.getClass(), int.class).newInstance(act, 0);
            r.getClass().getMethod("invoke").invoke(r);
            return true;
        } catch (Throwable t) {
            Log.e(UiTheme.TAG, "openProfile failed", t);
            return false;
        }
    }

    static void triggerCallsMoreMenu(Activity act, View searchBar, View anchor) {
        if (act == null) return;
        setHeaderMoreAnchor(anchor);
        if (searchBar == null) searchBar = act.findViewById(UiTheme.ID_SEARCH_BAR);
        if (searchBar != null) {
            try {
                View menuBtn = searchBar.findViewById(UiTheme.ID_MENU);
                if (menuBtn == null) {
                    int id = act.getResources().getIdentifier("menu", "id", act.getPackageName());
                    if (id > 0) menuBtn = searchBar.findViewById(id);
                }
                if (menuBtn != null && menuBtn.performClick()) return;
            } catch (Throwable ignored) {}
        }
        showFallback(act, anchor);
    }

    static void triggerContactsMoreMenu(final Activity act, final View anchor) {
        if (act == null || anchor == null) return;
        setHeaderMoreAnchor(anchor);
        int tint = UiTheme.isDark(act) ? 0xFFE3E5EA : 0xFF1F2329;
        ArrayList<Entry> items = new ArrayList<>();
        final View toolbar = act.findViewById(UiTheme.ID_CONTACTS_TOOLBAR);
        if (toolbar != null) {
            try {
                Object menuObj = toolbar.getClass().getMethod("getMenu").invoke(toolbar);
                if (menuObj instanceof Menu) {
                    final Menu menu = (Menu) menuObj;
                    for (int i = 0; i < menu.size(); i++) {
                        final MenuItem item = menu.getItem(i);
                        if (item == null || !item.isVisible()) continue;
                        int itemId = item.getItemId();
                        String title = item.getTitle() != null ? item.getTitle().toString().trim() : "";
                        if (title.isEmpty() && item.getContentDescription() != null) {
                            title = item.getContentDescription().toString().trim();
                        }
                        if (title.isEmpty()) {
                            if (itemId == UiTheme.ID_ACTION_SEARCH) title = "Search";
                            else if (itemId == UiTheme.ID_ACTION_FILTER) title = "Sort contacts";
                            else if (itemId == UiTheme.ID_ACTION_ADD_CONTACT) title = "New contact";
                        }
                        if (title.isEmpty()) continue;
                        Drawable icon = item.getIcon();
                        if (icon != null) {
                            icon = icon.mutate();
                            icon.setTint(tint);
                        }
                        items.add(new Entry(title, icon, false, new Runnable() {
                            @Override public void run() { invokeContactsToolbarItem(act, toolbar, menu, item); }
                        }));
                    }
                }
            } catch (Throwable ignored) {}
        }
        boolean hasToolbarItems = !items.isEmpty();
        items.add(new Entry("Favorites", loadTintedDrawable(act, UiTheme.DRAWABLE_HEART_OUTLINE, tint), hasToolbarItems, new Runnable() {
            @Override public void run() { openFavoritesTab(act); }
        }));
        items.add(new Entry("Profile", new HeaderAndDockViews.ProfileCircleDrawable(tint), false, new Runnable() {
            @Override public void run() { openProfile(act); }
        }));
        showPopup(act, anchor, items, null);
    }

    private static void invokeContactsToolbarItem(Activity act, View toolbar, Menu menu, MenuItem item) {
        int itemId = item.getItemId();
        if (itemId == UiTheme.ID_ACTION_SEARCH) {
            ModernUiHelper.triggerSearch(act, UiTheme.TAB_CONTACTS);
            return;
        }
        if (toolbar != null) {
            for (Class<?> cls = toolbar.getClass(); cls != null && cls != View.class && cls != Object.class; cls = cls.getSuperclass()) {
                for (Field f : cls.getDeclaredFields()) {
                    try {
                        f.setAccessible(true);
                        Object obj = f.get(toolbar);
                        if (obj == null || obj == toolbar || obj == menu || obj.getClass().isPrimitive()) continue;
                        for (Method m : obj.getClass().getMethods()) {
                            if ("onMenuItemClick".equals(m.getName()) && m.getParameterTypes().length == 1 && m.getParameterTypes()[0] == MenuItem.class) {
                                m.setAccessible(true);
                                if (Boolean.TRUE.equals(m.invoke(obj, item))) return;
                            }
                        }
                    } catch (Throwable ignored) {}
                }
            }
            try {
                View btn = toolbar.findViewById(itemId);
                if (btn != null && btn.performClick()) return;
            } catch (Throwable ignored) {}
        }
        try {
            menu.performIdentifierAction(itemId, 0);
        } catch (Throwable ignored) {}
    }

    private static Drawable loadTintedDrawable(Activity act, int resId, int tint) {
        try {
            Drawable d = act.getDrawable(resId);
            if (d != null) {
                Drawable m = d.mutate();
                m.setTint(tint);
                return m;
            }
        } catch (Throwable ignored) {}
        return null;
    }

    private static void showFallback(final Activity act, View anchor) {
        if (act == null || anchor == null) return;
        ArrayList<Entry> items = new ArrayList<>();
        int tint = UiTheme.isDark(act) ? 0xFFE3E5EA : 0xFF1F2329;
        items.add(new Entry("Favorites", loadTintedDrawable(act, UiTheme.DRAWABLE_HEART_OUTLINE, tint), false, new Runnable() {
            @Override public void run() { openFavoritesTab(act); }
        }));
        items.add(new Entry("Profile", new HeaderAndDockViews.ProfileCircleDrawable(tint), false, new Runnable() {
            @Override public void run() { openProfile(act); }
        }));
        showPopup(act, anchor, items, null);
    }

    static boolean tryShowGlassPopupMenu(Object popupMenuObj) {
        if (popupMenuObj == null) return false;
        try {
            Class<?> cls = popupMenuObj.getClass();
            Object ctxObj = cls.getField("a").get(popupMenuObj);
            Object menuObj = cls.getField("b").get(popupMenuObj);
            Object anchorObj = cls.getField("c").get(popupMenuObj);
            final Object listenerObj = cls.getField("e").get(popupMenuObj);
            final Object dismissObj = cls.getField("f").get(popupMenuObj);
            if (!(ctxObj instanceof Context) || !(menuObj instanceof Menu) || !(anchorObj instanceof View)) {
                return false;
            }
            final Activity act = UiTheme.unwrapActivity((Context) ctxObj);
            if (act == null || act.isFinishing()) return false;
            final Menu menu = (Menu) menuObj;
            final View anchor = (View) anchorObj;

            ArrayList<Entry> entries = new ArrayList<>();
            for (int i = 0; i < menu.size(); i++) {
                final MenuItem item = menu.getItem(i);
                if (item == null || !item.isVisible()) continue;
                String title = item.getTitle() != null ? item.getTitle().toString().trim() : "";
                if (title.isEmpty()) continue;
                entries.add(new Entry(title, item.getIcon(), false, new Runnable() {
                    @Override
                    public void run() {
                        try {
                            int id = item.getItemId();
                            if (id == UiTheme.ID_MENU_FAVORITES) {
                                openFavoritesTab(act);
                                return;
                            }
                            if (id == UiTheme.ID_MENU_PROFILE) {
                                openProfile(act);
                                return;
                            }
                            if (listenerObj != null) {
                                Method m = listenerObj.getClass().getMethod("onMenuItemClick", MenuItem.class);
                                Boolean handled = (Boolean) m.invoke(listenerObj, item);
                                if (Boolean.TRUE.equals(handled)) return;
                            }
                            menu.performIdentifierAction(id, 0);
                        } catch (Throwable ignored) {}
                    }
                }));
            }
            if (entries.isEmpty()) return false;

            final Object pp = popupMenuObj;
            Runnable onDismiss = dismissObj != null ? new Runnable() {
                @Override
                public void run() {
                    invokeDismissCallback(dismissObj, pp);
                }
            } : null;
            return showPopup(act, anchor, entries, onDismiss);
        } catch (Throwable ignored) {
            return false;
        }
    }

    private static void invokeDismissCallback(Object dismissObj, Object popupMenuObj) {
        if (dismissObj == null) return;
        try {
            // q.w1 (e.g. ba0.o1) defines 0-arg onDismiss(). Do NOT match unrelated 1-arg methods!
            Method m0 = dismissObj.getClass().getMethod("onDismiss");
            m0.invoke(dismissObj);
            return;
        } catch (Throwable ignored) {}
        if (popupMenuObj != null) {
            try {
                Method m1 = dismissObj.getClass().getMethod("onDismiss", popupMenuObj.getClass());
                m1.invoke(dismissObj, popupMenuObj);
            } catch (Throwable ignored) {}
        }
    }

    private static boolean showPopup(Activity act, View anchor, List<Entry> entries, Runnable onDismiss) {
        removeOverlayImmediate();
        FrameLayout host = ModernUiHelper.getOverlayHost();
        if (host == null || host.getContext() != act) {
            View c = act.findViewById(android.R.id.content);
            if (!(c instanceof FrameLayout)) return false;
            host = (FrameLayout) c;
        }
        View src = act.findViewById(UiTheme.ID_FRAGMENT_CONTAINER);
        if (src == null) return false;

        // Guarantee a fresh same-window GPU blur snapshot before drawing the dropdown
        BlurEngine.refreshSnapshot(
            src,
            null,
            ModernUiHelper.getActiveTab(),
            ModernUiHelper.getLastBlurScrollKey(),
            0.0f,
            true
        );

        boolean dark = UiTheme.isDark(act);
        float radius = UiTheme.dp(act, 20);
        final int width = Math.min(UiTheme.sScreenWidthPx - UiTheme.dp(act, 32), UiTheme.dp(act, 256));

        final FrameLayout scrim = new FrameLayout(act);
        scrim.setClickable(true);
        scrim.setFocusable(true);
        scrim.setClipChildren(false);
        scrim.setClipToPadding(false);
        scrim.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                dismissActive();
            }
        });

        final BlurEngine.BackdropGlassFrame card = new BlurEngine.BackdropGlassFrame(act, src, false, radius);
        card.setSurface(BlurEngine.SURFACE_POPUP);
        card.setElevation(UiTheme.dp(act, 14));
        card.setClickable(true);
        // Stock popup spotlight: TYPE_TRANSLUCENT_LARGE_1 (OVERLAY, dark peak 0.10, r=100->800)
        card.setSpotlight(new BlurEngine.SurfaceSpotlightDrawable(
                act, false, 0.10f, 0.60f, 100.0f, 800.0f, radius));
        final ColorOsPhysics.TouchMotionController cardMotion = new ColorOsPhysics.TouchMotionController(act, card, new Runnable() {
            @Override public void run() {
                if (sActiveCardMotion == null) return;
                applyCardTransform(card, width);
            }
        });
        final ColorOsPhysics.Spring openScale = new ColorOsPhysics.Spring(
                0.0f, ColorOsPhysics.responseToStiffness(0.40f), ColorOsPhysics.bounceToDamping(0.20f), 0.002f,
                new ColorOsPhysics.Spring.Out() {
                    @Override public void set(float v) { applyCardTransform(card, width); }
                });
        final ColorOsPhysics.Spring openAlpha = new ColorOsPhysics.Spring(
                0.0f, ColorOsPhysics.responseToStiffness(0.30f), ColorOsPhysics.bounceToDamping(0.0f), 0.002f,
                new ColorOsPhysics.Spring.Out() {
                    @Override public void set(float v) { applyCardTransform(card, width); }
                });
        LinearLayout list = new LinearLayout(act);
        list.setOrientation(LinearLayout.VERTICAL);
        int pv = UiTheme.dp(act, 8); // stock coui_popup_list_padding_vertical
        list.setPadding(0, pv, 0, pv);

        // Stock ?couiColorLabelPrimary & coui_popup_list_group_divider_color
        int textCol = dark ? 0xE6FFFFFF : 0xE6000000;
        int divCol = dark ? 0x1FFFFFFF : 0x14000000;
        final float maskMarginH = UiTheme.dp(act, 8); // coui_popup_list_window_mask_margin_horizontal
        final float maskRadius = UiTheme.dp(act, 20); // coui_popup_list_window_vertical_mask_radius
        final SlidingHighlightDrawable highlight = new SlidingHighlightDrawable(dark, maskMarginH, maskRadius);
        list.setBackground(highlight);
        final View postTarget = act.getWindow() != null ? act.getWindow().getDecorView() : null;
        final ArrayList<RowHolder> rowHolders = new ArrayList<>();

        for (final Entry e : entries) {
            if (e.dividerBefore) {
                View sep = new View(act);
                sep.setBackgroundColor(divCol);
                LinearLayout.LayoutParams slp = new LinearLayout.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT, Math.max(1, Math.round(UiTheme.sDensity * 0.5f)));
                int sh = UiTheme.dp(act, 20); // coui_popup_list_default_divider_margin_horizontal
                slp.leftMargin = sh;
                slp.rightMargin = sh;
                int sv = UiTheme.dp(act, 6); // half of 12dp group divider total height
                slp.topMargin = sv;
                slp.bottomMargin = sv;
                list.addView(sep, slp);
            }
            LinearLayout row = new LinearLayout(act);
            row.setOrientation(LinearLayout.HORIZONTAL);
            row.setGravity(Gravity.CENTER_VERTICAL);
            int ph = UiTheme.dp(act, 20); // coui_popup_list_window_item_icon_margin_left
            int rowPv = UiTheme.dp(act, 8); // coui_popup_list_window_item_padding_top_and_bottom
            row.setPadding(ph, rowPv, ph, rowPv);
            row.setMinimumHeight(UiTheme.dp(act, 40)); // coui_popup_list_window_item_min_height

            if (e.icon != null) {
                ImageView iv = new ImageView(act);
                iv.setImageDrawable(e.icon);
                int isz = UiTheme.dp(act, 20);
                LinearLayout.LayoutParams ilp = new LinearLayout.LayoutParams(isz, isz);
                ilp.rightMargin = UiTheme.dp(act, 12); // coui_popup_list_window_item_icon_margin_right
                row.addView(iv, ilp);
            }

            TextView tv = new TextView(act);
            tv.setText(e.title);
            tv.setTextColor(textCol);
            tv.setTextSize(TypedValue.COMPLEX_UNIT_SP, 15);
            tv.setTypeface(UiTheme.font(400));
            tv.setSingleLine(true);
            row.addView(tv, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1.0f));

            rowHolders.add(new RowHolder(row, e.action));
            list.addView(row, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT
            ));
        }

        // Slide-to-select & edge stretch across rows inside open popup card
        card.setOnTouchListener(new View.OnTouchListener() {
            @Override
            public boolean onTouch(View v, MotionEvent ev) {
                int a = ev.getActionMasked();
                if (a == MotionEvent.ACTION_DOWN) {
                    sActiveStretching = false;
                    handleCardPointer(ev);
                    return true;
                }
                if (a == MotionEvent.ACTION_MOVE) {
                    handleCardPointer(ev);
                    return true;
                }
                if (a == MotionEvent.ACTION_UP) {
                    int hitIdx = rowIndexAt(ev.getRawX(), ev.getRawY());
                    releaseCardFeedback(ev);
                    if (hitIdx >= 0) fireRow(hitIdx);
                    return true;
                }
                if (a == MotionEvent.ACTION_CANCEL) {
                    releaseCardFeedback(ev);
                    return true;
                }
                return true;
            }
        });

        card.addView(list, new ViewGroup.LayoutParams(
            ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT
        ));

        View resolvedAnchor = anchor;
        if (resolvedAnchor == null || !resolvedAnchor.isShown() || resolvedAnchor.getWidth() <= 0) {
            View fallback = sHeaderMoreAnchorRef != null ? sHeaderMoreAnchorRef.get() : null;
            if (fallback != null && fallback.isShown() && fallback.getWidth() > 0) {
                resolvedAnchor = fallback;
            }
        }
        int pad = UiTheme.dp(act, 12);
        int x;
        int y;
        if (resolvedAnchor != null && resolvedAnchor.isShown()) {
            int[] loc = new int[2];
            resolvedAnchor.getLocationOnScreen(loc);
            x = loc[0] + resolvedAnchor.getWidth() - width;
            y = loc[1] + resolvedAnchor.getHeight() + UiTheme.dp(act, 6);
        } else {
            x = UiTheme.sScreenWidthPx - width - pad;
            y = UiTheme.headerBtnTop(act) + UiTheme.refPx(act, UiTheme.REF_HEADER_BTN_SIZE) + UiTheme.dp(act, 6);
        }
        x = Math.max(pad, Math.min(x, UiTheme.sScreenWidthPx - width - pad));
        y = Math.max(UiTheme.sStatusBarPx + UiTheme.dp(act, 8), Math.min(y, UiTheme.sScreenHeightPx - pad));

        int[] hostLoc = new int[2];
        host.getLocationOnScreen(hostLoc);
        FrameLayout.LayoutParams clp = new FrameLayout.LayoutParams(width, ViewGroup.LayoutParams.WRAP_CONTENT, Gravity.TOP | Gravity.START);
        clp.leftMargin = Math.max(0, x - hostLoc[0]);
        clp.topMargin = Math.max(0, y - hostLoc[1]);
        scrim.addView(card, clp);

        sActiveOverlayRef = new WeakReference<>(scrim);
        sActiveCardRef = new WeakReference<>(card);
        sActiveCardMotion = cardMotion;
        sActiveScaleSpring = openScale;
        sActiveAlphaSpring = openAlpha;
        sActiveHighlight = highlight;
        sActiveRows = rowHolders;
        sActiveHoveredIdx = -1;
        sActiveStretching = false;
        sClosing = false;
        sActivePostTarget = postTarget;
        sActiveDismissCb = onDismiss;
        host.addView(scrim, new FrameLayout.LayoutParams(
            ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT
        ));
        scrim.bringToFront();

        // Stock BasePopupMenuAnimationController enter springs (scale r=0.40 b=0.20, alpha r=0.30 b=0.0)
        card.setPivotX(width - UiTheme.dp(act, 24));
        card.setPivotY(0.0f);
        card.setAlpha(0.0f);
        card.setScaleX(0.0f);
        card.setScaleY(0.0f);
        openScale.to(1.0f);
        openAlpha.to(1.0f);
        return true;
    }

    private static final class SlidingHighlightDrawable extends Drawable {
        private final boolean dark;
        private final float marginHPx;
        private final float radiusPx;
        private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Path clip = new Path();
        private final ColorOsPhysics.Spring topSpring;
        private final ColorOsPhysics.Spring heightSpring;
        private final ColorOsPhysics.Spring alphaSpring;
        private boolean hasPos;

        SlidingHighlightDrawable(boolean dark, float marginHPx, float radiusPx) {
            this.dark = dark;
            this.marginHPx = marginHPx;
            this.radiusPx = radiusPx;
            paint.setColor(dark ? 0x33FFFFFF : 0x1F000000);
            paint.setAlpha(0);
            float slideK = ColorOsPhysics.responseToStiffness(0.18f);
            float slideD = 0.86f;
            topSpring = new ColorOsPhysics.Spring(0.0f, slideK, slideD, 0.25f, new ColorOsPhysics.Spring.Out() {
                @Override public void set(float v) { invalidateSelf(); }
            });
            heightSpring = new ColorOsPhysics.Spring(0.0f, slideK, slideD, 0.25f, new ColorOsPhysics.Spring.Out() {
                @Override public void set(float v) { invalidateSelf(); }
            });
            alphaSpring = new ColorOsPhysics.Spring(0.0f, ColorOsPhysics.responseToStiffness(0.16f), 1.0f, 0.002f, new ColorOsPhysics.Spring.Out() {
                @Override public void set(float v) { invalidateSelf(); }
            });
        }

        void moveTo(float top, float height) {
            if (!hasPos || alphaSpring.x < 0.05f) {
                hasPos = true;
                topSpring.snap(top);
                heightSpring.snap(height);
            } else {
                topSpring.to(top);
                heightSpring.to(height);
            }
            alphaSpring.tuneResponseBounce(0.14f, 0.0f);
            alphaSpring.to(1.0f);
        }

        void hide() {
            alphaSpring.tuneResponseBounce(0.24f, 0.0f);
            alphaSpring.to(0.0f);
        }

        @Override public void draw(Canvas c) {
            float a = Math.max(0.0f, Math.min(1.0f, alphaSpring.x));
            if (a <= 0.005f) return;
            Rect b = getBounds();
            float w = Math.max(0.0f, b.width() - marginHPx * 2.0f);
            float h = Math.max(0.0f, heightSpring.x);
            if (w <= 0.0f || h <= 0.0f) return;
            int baseA = dark ? 0x33 : 0x1F;
            paint.setAlpha(Math.round(baseA * a));
            float r = Math.min(radiusPx, Math.min(w, h) * 0.5f);
            c.save();
            c.translate(b.left + marginHPx, b.top + topSpring.x);
            BlurEngine.buildSmoothRoundRect(clip, w, h, r);
            c.drawPath(clip, paint);
            c.restore();
        }
        @Override public void setAlpha(int alpha) {}
        @Override public void setColorFilter(ColorFilter f) {}
        @Override public int getOpacity() { return PixelFormat.TRANSLUCENT; }
    }

    private static final class RowHolder {
        final View view;
        final Runnable action;

        RowHolder(View view, Runnable action) {
            this.view = view;
            this.action = action;
        }
    }

    private static final class Entry {
        final String title;
        final Drawable icon;
        final boolean dividerBefore;
        final Runnable action;

        Entry(String title, Drawable icon, boolean dividerBefore, Runnable action) {
            this.title = title;
            this.icon = icon;
            this.dividerBefore = dividerBefore;
            this.action = action;
        }
    }
}
