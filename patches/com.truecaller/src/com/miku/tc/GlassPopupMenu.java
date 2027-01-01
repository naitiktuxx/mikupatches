package com.miku.tc;

import android.app.Activity;
import android.content.Context;
import android.graphics.Color;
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
    private static Runnable sActiveDismissCb;

    private GlassPopupMenu() {}

    static boolean isShowing() {
        FrameLayout f = sActiveOverlayRef != null ? sActiveOverlayRef.get() : null;
        return f != null && f.isAttachedToWindow();
    }

    static boolean dismissIfShowing() {
        if (!isShowing()) return false;
        dismissActive();
        return true;
    }

    private static void dismissActive() {
        final FrameLayout overlay = sActiveOverlayRef != null ? sActiveOverlayRef.get() : null;
        sActiveOverlayRef = null;
        Runnable cb = sActiveDismissCb;
        sActiveDismissCb = null;
        if (overlay != null && overlay.getParent() instanceof ViewGroup) {
            ((ViewGroup) overlay.getParent()).removeView(overlay);
        }
        if (cb != null) {
            try { cb.run(); } catch (Throwable ignored) {}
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
        dismissActive();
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
        int width = Math.min(UiTheme.sScreenWidthPx - UiTheme.dp(act, 32), UiTheme.dp(act, 256));

        final FrameLayout scrim = new FrameLayout(act);
        scrim.setClickable(true);
        scrim.setFocusable(true);
        scrim.setClipChildren(false);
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
        LinearLayout list = new LinearLayout(act);
        list.setOrientation(LinearLayout.VERTICAL);
        int pv = UiTheme.dp(act, 6);
        list.setPadding(0, pv, 0, pv);

        int textCol = dark ? 0xFFF2F4F8 : 0xFF14161A;
        int rippleCol = dark ? 0x26FFFFFF : 0x18000000;
        final View postTarget = act.getWindow() != null ? act.getWindow().getDecorView() : null;

        for (final Entry e : entries) {
            if (e.dividerBefore) {
                View sep = new View(act);
                sep.setBackgroundColor(dark ? 0x18FFFFFF : 0x12000000);
                LinearLayout.LayoutParams slp = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 1);
                int sh = UiTheme.dp(act, 16);
                slp.leftMargin = sh;
                slp.rightMargin = sh;
                int sv = UiTheme.dp(act, 4);
                slp.topMargin = sv;
                slp.bottomMargin = sv;
                list.addView(sep, slp);
            }
            LinearLayout row = new LinearLayout(act);
            row.setOrientation(LinearLayout.HORIZONTAL);
            row.setGravity(Gravity.CENTER_VERTICAL);
            int ph = UiTheme.dp(act, 16);
            int rowPv = UiTheme.dp(act, 12);
            row.setPadding(ph, rowPv, ph, rowPv);
            GradientDrawable mask = new GradientDrawable();
            mask.setColor(Color.WHITE);
            row.setBackground(new RippleDrawable(ColorStateList.valueOf(rippleCol), null, mask));

            if (e.icon != null) {
                ImageView iv = new ImageView(act);
                iv.setImageDrawable(e.icon);
                int isz = UiTheme.dp(act, 20);
                LinearLayout.LayoutParams ilp = new LinearLayout.LayoutParams(isz, isz);
                ilp.rightMargin = UiTheme.dp(act, 12);
                row.addView(iv, ilp);
            }

            TextView tv = new TextView(act);
            tv.setText(e.title);
            tv.setTextColor(textCol);
            tv.setTextSize(TypedValue.COMPLEX_UNIT_SP, 15);
            tv.setTypeface(UiTheme.font(500));
            tv.setSingleLine(true);
            row.addView(tv, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1.0f));

            row.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    dismissActive();
                    if (e.action != null) {
                        if (postTarget != null) postTarget.post(e.action);
                        else e.action.run();
                    }
                }
            });
            list.addView(row, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT
            ));
        }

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
        sActiveDismissCb = onDismiss;
        host.addView(scrim, new FrameLayout.LayoutParams(
            ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT
        ));
        scrim.bringToFront();

        card.setPivotX(width - UiTheme.dp(act, 24));
        card.setPivotY(0.0f);
        card.setAlpha(0.0f);
        card.setScaleX(0.92f);
        card.setScaleY(0.92f);
        card.animate().alpha(1.0f).scaleX(1.0f).scaleY(1.0f).setDuration(150).setInterpolator(UiTheme.EASE_OUT).start();
        return true;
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
