package com.miku.tc;

import android.app.Activity;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.PathInterpolator;

/**
 * Shared constants, metrics, palette, typography, and small helpers for the
 * clean-sheet Truecaller native glass UI package.
 */
final class UiTheme {
    static final String TAG = "MikuTCUI";

    // Tabs
    static final int TAB_CALLS = 0;
    static final int TAB_MESSAGES = 1;
    static final int TAB_CONTACTS = 2;

    // Call feature bitmask
    static final int FEATURE_HD = 1;
    static final int FEATURE_VOWIFI = 2;
    static final int FEATURE_VOLTE = 4;
    static final int FEATURE_VO5G = 8;

    // Resource IDs verified against Truecaller v26.31.5
    static final int ID_ROOT = 0x7f0a0cb9;               // 2131365049
    static final int ID_COORDINATOR = 0x7f0a0cbc;        // 2131365052
    static final int ID_FRAGMENT_CONTAINER = 0x7f0a08a7; // 2131364007
    static final int ID_OVERLAY_CALL_LOG = 0x7f0a08a8;   // 2131364008
    static final int ID_APP_BAR = 0x7f0a01e4;            // 2131362276
    static final int ID_SEARCH_WRAPPER = 0x7f0a07ec;     // 2131363820
    static final int ID_SEARCH_BAR = 0x7f0a1186;         // 2131366278
    static final int ID_MAIN_HEADER_VIEW = 0x7f0a0cbd;   // 2131365053
    static final int ID_MENU = 0x7f0a0dbf;               // 2131365311
    static final int ID_ACTION_ADD_CONTACT = 0x7f0a0077; // 2131361911
    static final int ID_ACTION_FILTER = 0x7f0a008a;      // 2131361930
    static final int ID_ACTION_SEARCH = 0x7f0a009f;      // 2131361951
    static final int ID_BOTTOM_BAR = 0x7f0a02d8;         // 2131362520
    static final int ID_BOTTOM_DIVIDER = 0x7f0a02da;     // 2131362522
    static final int ID_FLOATING_GROUP = 0x7f0a0886;     // 2131363974
    static final int ID_FAB = 0x7f0a0887;                // 2131363975
    static final int ID_HISTORY_LIST = 0x7f0a0a6e;       // 2131364462
    static final int ID_CONTACTS_LIST = 0x7f0a054b;      // 2131363147
    static final int ID_CONTACTS_APPBAR = 0x7f0a01dd;    // 2131362269
    static final int ID_CONTACTS_TOOLBAR = 0x7f0a14bf;   // 2131367103
    static final int ID_CONTACTS_TOOLBAR_DIV = 0x7f0a14c3;
    static final int ID_CONTACTS_FASTSCROLL = 0x7f0a07f8;
    static final int ID_CONTACTS_SEARCH_INC = 0x7f0a0b25;

    // BottomBar menu item IDs (BottomBarView.BottomBarMenuItemId)
    static final int ID_MENU_ITEM_CALLS = 0x7f0a0018;    // 2131361816
    static final int ID_MENU_ITEM_MESSAGES = 0x7f0a001b; // 2131361819
    static final int ID_MENU_ITEM_VOICEMAIL = 0x7f0a001e;// 2131361822 (Contacts tab)

    // Call row child IDs
    static final int ID_CALL_ACTION_PRIMARY = 0x7f0a0100; // 2131362048
    static final int ID_CALL_AVATAR = 0x7f0a024e;         // 2131362382
    static final int ID_CALL_AVAIL = 0x7f0a0247;          // 2131362375
    static final int ID_CALL_STATUS_ICON = 0x7f0a03e0;    // 2131362784
    static final int ID_CALL_SIM_ICON = 0x7f0a124e;       // 2131366478
    static final int ID_CALL_SUBTITLE = 0x7f0a1322;       // 2131366690
    static final int ID_CALL_LABEL = 0x7f0a1460;          // 2131367008
    static final int ID_CALL_TITLE = 0x7f0a1475;          // 2131367029
    static final int ID_CALL_BADGE = 0x7f0a1488;          // 2131367048
    static final int ID_CALL_PLAY_BTN = 0x7f0a0f71;       // 2131365745
    static final int ID_CALL_WIFI_ICON = 0x7f0a16ae;      // 2131367598

    // Menu & drawables
    static final int ID_MENU_FAVORITES = 256723831;
    static final int ID_MENU_PROFILE = 256723832;
    static final int DRAWABLE_HEART_OUTLINE = 0x7f080833; // 2131232643
    static final int DRAWABLE_INFO_OUTLINE = 0x7f080a58;  // 2131233368

    // OnePlus Phone reference geometry (909px design width)
    static final float REF_W = 909.0f;
    static final float REF_AVATAR_LEFT = 40.0f;
    static final float REF_AVATAR_SIZE = 101.0f;
    // Both OptimizedAvatarXView (125/140=0.892) and AvatarXView (162/182=0.890)
    // draw their circle at ~0.89x of the view box, so a 113 refPx box at x=34
    // renders an exact 101 refPx circle aligned at x=40 across Calls & Contacts.
    static final float REF_AVATAR_BOX = 113.0f;
    static final float REF_AVATAR_BOX_LEFT = 34.0f;
    static final float REF_TEXT_LEFT = 171.0f;
    static final float REF_DIVIDER_LEFT = 171.0f;
    static final float REF_DIVIDER_RIGHT = 869.0f;
    static final float REF_DIVIDER_RIGHT_AZ = 819.0f;
    static final float REF_CALL_ROW_H = 176.0f;
    static final float REF_CONTACT_ROW_H = 162.0f;
    static final float REF_HEADER_BTN_SIZE = 100.0f;
    static final float REF_HEADER_COLLAPSED_CY = 166.0f;
    static final float REF_HEADER_SEARCH_CX = 693.0f;
    static final float REF_HEADER_MORE_CX = 819.0f;
    static final float REF_DOCK_H = 141.0f;
    static final float REF_DOCK_BOTTOM_MARGIN = 60.0f;
    static final float REF_DOCK_PILL_L = 100.0f;
    static final float REF_DOCK_PILL_R = 671.0f;
    static final float REF_DOCK_FAB_GAP = 57.0f;
    static final float REF_DOCK_FAB_R_MARGIN = 40.0f;
    static final float DOCK_HEIGHT_DP = 64.0f;
    static final float DOCK_SIDE_MARGIN_DP = 16.0f;

    // View tag keys
    static final int TAG_APPLIED = 0x5f4d4ba0;
    static final int TAG_ORIG_TOP_PAD = 0x5f4d4ba1;
    static final int TAG_ORIG_BOTTOM_PAD = 0x5f4d4ba2;
    static final int TAG_CONTACTS_WIRED = 0x5f4d4ba3;
    static final int TAG_ROW_STYLED = 0x5f4d4ba4;
    static final int TAG_MSG_SEARCH_STYLED = 0x5f4d4ba5;
    static final int TAG_CALL_ICON_COLOR = 0x5f4d4ba6;
    static final int TAG_CALL_ROW_REFS = 0x5f4d4ba7;
    static final int TAG_CALLS_WIRED = 0x5f4d4ba8;
    static final int TAG_DOCK_ITEM_WIRED = 0x5f4d4ba9;
    static final int TAG_DOCK_HIGHLIGHT = 0x5f4d4baa;
    static final int TAG_FAB_PRESS_WIRED = 0x5f4d4bab;
    static final int TAG_BOUNCE_WIRED = 0x5f4d4bac;
    static final int TAG_AVATAR_COLOR = 0x5f4d4bad;
    static final int TAG_DOCK_ICON_STATE = 0x5f4d4bae;
    static final int TAG_AVATAR_KEY = 0x5f4d4baf;
    static final int TAG_CALL_BIND_KEY = 0x5f4d4bb0;
    static final int TAG_CALL_WIFI_NATIVE = 0x5f4d4bb1;

    // Shared bright native avatar palette
    static final Integer[] NATIVE_AVATAR_BG = {
        -16537100, -10044566, -2065825, -6526242, -26624, -16728876, -8812853
    };
    static final Integer[] NATIVE_AVATAR_TEXT = {
        -1, -1, -1, -1, -1, -1, -1
    };

    // Motion curves
    static final PathInterpolator EASE_OUT = new PathInterpolator(0.2f, 0.0f, 0.0f, 1.0f);
    static final PathInterpolator TAB_IN_EASE = new PathInterpolator(0.0f, 0.0f, 0.2f, 1.0f);

    // Live runtime display state
    static volatile float sDensity = 3.5f;
    static volatile int sScreenWidthPx = 1264;
    static volatile int sScreenHeightPx = 2780;
    static volatile int sStatusBarPx = 140;
    static volatile int sNavBarPx = 56;

    // Cached system fonts
    private static Typeface sFont400;
    private static Typeface sFont500;
    private static Typeface sFont600;
    private static Typeface sFont700;

    private UiTheme() {}

    static void initMetrics(Activity activity) {
        if (activity == null) return;
        Resources r = activity.getResources();
        sDensity = r.getDisplayMetrics().density;
        sScreenWidthPx = Math.max(720, r.getDisplayMetrics().widthPixels);
        sScreenHeightPx = Math.max(1280, r.getDisplayMetrics().heightPixels);
        sStatusBarPx = resolveBarHeight(activity, "status_bar_height", dp(activity, 40));
        sNavBarPx = resolveBarHeight(activity, "navigation_bar_height", dp(activity, 16));
    }

    private static int resolveBarHeight(Context ctx, String name, int fallback) {
        try {
            int id = ctx.getResources().getIdentifier(name, "dimen", "android");
            if (id > 0) {
                int px = ctx.getResources().getDimensionPixelSize(id);
                if (px > 0) return px;
            }
        } catch (Throwable ignored) {}
        return fallback;
    }

    static int dp(Context ctx, int dp) {
        float d = ctx != null ? ctx.getResources().getDisplayMetrics().density : sDensity;
        return Math.max(1, Math.round(dp * d));
    }

    static float refDp(Context ctx, float refVal) {
        float d = ctx != null ? ctx.getResources().getDisplayMetrics().density : sDensity;
        int w = ctx != null ? ctx.getResources().getDisplayMetrics().widthPixels : sScreenWidthPx;
        return ((w / Math.max(0.5f, d)) / REF_W) * refVal;
    }

    static int refPx(Context ctx, float refVal) {
        int w = ctx != null ? ctx.getResources().getDisplayMetrics().widthPixels : sScreenWidthPx;
        return Math.round((w / REF_W) * refVal);
    }

    static int headerBtnTop(Context ctx) {
        return sStatusBarPx + refPx(ctx, 22.0f);
    }

    static int headerExpandedBottom(Context ctx, int tab) {
        if (tab == TAB_MESSAGES) {
            return sStatusBarPx + refPx(ctx, 185.0f);
        }
        return headerBtnTop(ctx) + refPx(ctx, REF_HEADER_BTN_SIZE) + refPx(ctx, tab == TAB_CONTACTS ? 196.0f : 126.0f);
    }

    static int topBlurHeight(Context ctx, int tab) {
        if (tab == TAB_MESSAGES) {
            return sStatusBarPx + refPx(ctx, 28.0f);
        }
        return headerExpandedBottom(ctx, tab) + refPx(ctx, 54.0f);
    }

    static int dockHeight(Context ctx) {
        return refPx(ctx, REF_DOCK_H);
    }

    static int dockBottomMargin(Context ctx) {
        return Math.max(refPx(ctx, REF_DOCK_BOTTOM_MARGIN), sNavBarPx + dp(ctx, 6));
    }

    static int dockTotalReserve(Context ctx) {
        return dockHeight(ctx) + dockBottomMargin(ctx) + dp(ctx, 16);
    }

    static boolean isDark(Context ctx) {
        if (ctx == null) return true;
        int mode = ctx.getResources().getConfiguration().uiMode & Configuration.UI_MODE_NIGHT_MASK;
        return mode == Configuration.UI_MODE_NIGHT_YES;
    }

    static Typeface font(int weight) {
        if (weight >= 700) {
            if (sFont700 == null) sFont700 = Typeface.create(Typeface.DEFAULT, 700, false);
            return sFont700;
        }
        if (weight >= 600) {
            if (sFont600 == null) sFont600 = Typeface.create(Typeface.DEFAULT, 600, false);
            return sFont600;
        }
        if (weight >= 500) {
            if (sFont500 == null) sFont500 = Typeface.create(Typeface.DEFAULT, 500, false);
            return sFont500;
        }
        if (sFont400 == null) sFont400 = Typeface.create(Typeface.DEFAULT, 400, false);
        return sFont400;
    }

    static int avatarColorForKey(String key) {
        if (key == null || key.isEmpty()) return NATIVE_AVATAR_BG[0];
        int h = key.hashCode() & 0x7fffffff;
        return NATIVE_AVATAR_BG[h % NATIVE_AVATAR_BG.length];
    }

    static Drawable transparentDrawable() {
        return new ColorDrawable(0);
    }

    static Activity unwrapActivity(Context ctx) {
        while (ctx instanceof ContextWrapper) {
            if (ctx instanceof Activity) return (Activity) ctx;
            ctx = ((ContextWrapper) ctx).getBaseContext();
        }
        return null;
    }

    static void hideView(View v) {
        if (v != null && v.getVisibility() != View.GONE) {
            v.setVisibility(View.GONE);
        }
    }

    static boolean enforceFullBleedParents(View root) {
        if (!(root instanceof ViewGroup)) return false;
        boolean changed = false;
        ViewGroup vg = (ViewGroup) root;
        if (vg.getFitsSystemWindows()) {
            vg.setFitsSystemWindows(false);
            changed = true;
        }
        if (vg.getPaddingTop() != 0 || vg.getPaddingBottom() != 0) {
            vg.setPadding(vg.getPaddingLeft(), 0, vg.getPaddingRight(), 0);
            changed = true;
        }
        ViewGroup.LayoutParams rlp = vg.getLayoutParams();
        if (rlp instanceof ViewGroup.MarginLayoutParams) {
            ViewGroup.MarginLayoutParams mlp = (ViewGroup.MarginLayoutParams) rlp;
            if (mlp.topMargin != 0 || mlp.bottomMargin != 0) {
                mlp.topMargin = 0;
                mlp.bottomMargin = 0;
                vg.setLayoutParams(mlp);
                changed = true;
            }
        }
        if (vg.getClipChildren()) vg.setClipChildren(false);
        if (vg.getClipToPadding()) vg.setClipToPadding(false);
        View coord = vg.findViewById(ID_COORDINATOR);
        if (coord instanceof ViewGroup) {
            ViewGroup cg = (ViewGroup) coord;
            if (cg.getFitsSystemWindows()) {
                cg.setFitsSystemWindows(false);
                changed = true;
            }
            if (cg.getPaddingTop() != 0 || cg.getPaddingBottom() != 0) {
                cg.setPadding(cg.getPaddingLeft(), 0, cg.getPaddingRight(), 0);
                changed = true;
            }
            if (cg.getClipChildren()) cg.setClipChildren(false);
            if (cg.getClipToPadding()) cg.setClipToPadding(false);
            changed |= makeCoordinatorFullBleed(coord);
        }
        View frag = vg.findViewById(ID_FRAGMENT_CONTAINER);
        if (frag != null) {
            if (frag.getPaddingTop() != 0 || frag.getPaddingBottom() != 0) {
                frag.setPadding(frag.getPaddingLeft(), 0, frag.getPaddingRight(), 0);
                changed = true;
            }
            if (frag instanceof ViewGroup) {
                ViewGroup fg = (ViewGroup) frag;
                if (fg.getClipChildren()) fg.setClipChildren(false);
                if (fg.getClipToPadding()) fg.setClipToPadding(false);
            }
            changed |= removeAppBarScrollingBehavior(frag);
        }
        return changed;
    }

    private static boolean makeCoordinatorFullBleed(View view) {
        if (view == null || view.getLayoutParams() == null) return false;
        ViewGroup.LayoutParams lp = view.getLayoutParams();
        Class<?> cls = lp.getClass();
        boolean changed = false;
        if ("e6.a".equals(cls.getName())) {
            changed |= setIntField(lp, cls, "j", -1); // bottomToTop
            changed |= setIntField(lp, cls, "k", 0);  // bottomToBottom = PARENT
            changed |= setIntField(lp, cls, "h", 0);  // topToTop = PARENT
            changed |= setIntField(lp, cls, "l", -1); // baselineToBaseline
            changed |= setIntField(lp, cls, "d", 0);  // leftToLeft
            changed |= setIntField(lp, cls, "g", 0);  // rightToRight
            changed |= setIntField(lp, cls, "q", 0);  // startToStart
            changed |= setIntField(lp, cls, "s", 0);  // endToEnd
        } else {
            changed |= setIntField(lp, cls, "bottomToTop", -1);
            changed |= setIntField(lp, cls, "bottomToBottom", 0);
            changed |= setIntField(lp, cls, "topToTop", 0);
            changed |= setIntField(lp, cls, "baselineToBaseline", -1);
            changed |= setIntField(lp, cls, "startToStart", 0);
            changed |= setIntField(lp, cls, "endToEnd", 0);
        }
        if (lp instanceof ViewGroup.MarginLayoutParams) {
            ViewGroup.MarginLayoutParams mlp = (ViewGroup.MarginLayoutParams) lp;
            if (mlp.leftMargin != 0 || mlp.topMargin != 0 || mlp.rightMargin != 0 || mlp.bottomMargin != 0) {
                mlp.setMargins(0, 0, 0, 0);
                changed = true;
            }
        }
        if (lp.width != 0 || lp.height != 0) {
            lp.width = 0;
            lp.height = 0;
            changed = true;
        }
        if (changed) view.setLayoutParams(lp);
        return changed;
    }

    static boolean removeAppBarScrollingBehavior(View view) {
        if (view == null || view.getLayoutParams() == null) return false;
        ViewGroup.LayoutParams lp = view.getLayoutParams();
        Class<?> cls = lp.getClass();
        try {
            if ("f6.b".equals(cls.getName())) {
                java.lang.reflect.Field f = cls.getField("a");
                if (f.get(lp) == null) return false;
                f.set(lp, null);
                view.setLayoutParams(lp);
                return true;
            }
            for (java.lang.reflect.Method m : cls.getMethods()) {
                if ("setBehavior".equals(m.getName()) && m.getParameterTypes().length == 1) {
                    m.invoke(lp, (Object) null);
                    view.setLayoutParams(lp);
                    return true;
                }
            }
        } catch (Throwable ignored) {}
        return false;
    }

    private static boolean setIntField(Object obj, Class<?> cls, String name, int val) {
        try {
            java.lang.reflect.Field f = cls.getField(name);
            if (f.getInt(obj) == val) return false;
            f.setInt(obj, val);
            return true;
        } catch (Throwable ignored) {
            return false;
        }
    }
}
