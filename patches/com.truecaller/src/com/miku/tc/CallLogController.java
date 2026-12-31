package com.miku.tc;

import android.content.Context;
import android.content.res.ColorStateList;
import android.database.Cursor;
import android.graphics.Color;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.RippleDrawable;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.provider.CallLog;
import android.text.TextUtils;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;

import java.lang.ref.WeakReference;
import java.lang.reflect.Field;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.regex.Pattern;

/**
 * Clean Call Log controller:
 * 1) Real adapter backing-list filtering via kf1.b0.c (no height=0 / GONE rows).
 * 2) Single bulk off-main-thread CallLog query for HD/VoWiFi features, with
 *    tag-guarded visible-row updates so recycled rows never flicker or leak data.
 * 3) Pre-compiled subtitle regexes and cached CallRowRefs with zero redundant
 *    bringToFront() / layout churn during binds.
 */
final class CallLogController {
    private static final int COLOR_NAME_NORMAL = 0xFFF1F1F1;
    private static final int COLOR_NAME_MISSED = 0xFFFF4D4D;
    private static final int COLOR_SUBTITLE = 0xFF959595;
    private static final int COLOR_TIME = 0xFF929292;
    private static final int COLOR_SPAM = 0xFFEE7E22;
    private static final int COLOR_SPAM_ICON = 0xFFE88539;
    private static final int COLOR_BADGE = 0xFF88888C;
    private static final int COLOR_INFO_DARK = 0xFF919191;
    private static final int COLOR_INFO_LIGHT = 0xFF6B6E75;
    private static final int COLOR_RED_ICON = 0xFFFF4D4D;
    private static final int COLOR_GREY_ICON = 0xFF86868A;

    private static final int BULK_LIMIT = 600;
    private static final long CACHE_TTL_MS = 30_000L;

    private static final Pattern PAT_SPLIT_DOT = Pattern.compile("\\s*[·•]\\s*");
    private static final Pattern PAT_DATE_TOK = Pattern.compile(
        "\\b(am|pm|yesterday|today|mon|tue|wed|thu|fri|sat|sun|jan|feb|mar|apr|may|jun|jul|aug|sep|oct|nov|dec)\\b"
    );
    private static final Pattern PAT_TIME_TOK = Pattern.compile("\\d{1,2}:\\d{2}.*");

    // Adapter backing-list filtering (kf1.b0)
    private static WeakReference<Object> sModelRef;
    private static volatile List<Object> sAllList;
    private static volatile List<Object> sMissedList;
    private static volatile boolean sMissedOnly;
    private static Field sFieldB0List;
    private static Field sFieldB0Filter;
    private static Field sFieldItemEvent;
    private static Field sFieldEventType;

    // Reflection cache for tf1.o call row item data
    private static boolean sItemFieldsResolved;
    private static Field sFldTitle;
    private static Field sFldNumber;
    private static Field sFldTs;

    // Async bulk CallLog features cache (immutable snapshot swap)
    private static volatile Map<String, Integer> sFeatureMap;
    private static volatile boolean sLoading;
    private static volatile long sLastLoadMs;
    private static final Handler MAIN_HANDLER = new Handler(Looper.getMainLooper());

    private CallLogController() {}

    static boolean isMissedOnly() {
        return sMissedOnly;
    }

    static List<?> onCallsListUpdated(Object model, List<?> list) {
        if (list == null) return null;
        try {
            if (model != null) {
                sModelRef = new WeakReference<>(model);
                if (sFieldB0List == null) sFieldB0List = model.getClass().getField("c");
                if (sFieldB0Filter == null) sFieldB0Filter = model.getClass().getField("b");
                Object filter = sFieldB0Filter.get(model);
                if (filter != null && !"NONE".equals(filter.toString())) {
                    return list;
                }
            }
            ArrayList<Object> all = new ArrayList<>(list);
            ArrayList<Object> missed = new ArrayList<>();
            int n = all.size();
            for (int i = 0; i < n; i++) {
                Object item = all.get(i);
                if (item == null) continue;
                if (sFieldItemEvent == null) sFieldItemEvent = item.getClass().getField("a");
                Object ev = sFieldItemEvent.get(item);
                if (ev == null) continue;
                if (sFieldEventType == null) sFieldEventType = ev.getClass().getField("t");
                if (sFieldEventType.getInt(ev) == 3) {
                    missed.add(item);
                }
            }
            sAllList = all;
            sMissedList = missed;
            BlurEngine.markDirty(true);
            return sMissedOnly ? missed : all;
        } catch (Throwable ignored) {
            return list;
        }
    }

    static void setMissedOnly(boolean missed) {
        if (sMissedOnly == missed) return;
        sMissedOnly = missed;
        BlurEngine.markDirty(true);
        try {
            Object model = sModelRef != null ? sModelRef.get() : null;
            List<Object> target = missed ? sMissedList : sAllList;
            if (model != null && sFieldB0List != null && target != null) {
                sFieldB0List.set(model, target);
            }
        } catch (Throwable ignored) {}

        ViewGroup rv = ModernUiHelper.getHistoryList();
        if (rv == null) return;
        try {
            Object adapter = rv.getClass().getMethod("getAdapter").invoke(rv);
            if (adapter != null) {
                adapter.getClass().getMethod("notifyDataSetChanged").invoke(adapter);
            }
            rv.getClass().getMethod("scrollToPosition", int.class).invoke(rv, 0);
        } catch (Throwable ignored) {}
    }

    static int getFeatures(Context ctx, String number, long tsMs) {
        return getFeaturesTagged(null, ctx, number, tsMs);
    }

    private static int lookupFeatures(Map<String, Integer> map, String number, long tsMs) {
        if (map == null || number == null || number.isEmpty() || tsMs <= 0L) return 0;
        long bucket = tsMs / 60_000L;
        Integer v = map.get(number + "|" + bucket);
        if (v != null) return v;
        v = map.get(number + "|" + (bucket - 1L));
        if (v != null) return v;
        v = map.get(number + "|" + (bucket + 1L));
        return v != null ? v : 0;
    }

    private static int getFeaturesTagged(CallRowRefs refs, Context ctx, String number, long tsMs) {
        if (ctx == null || number == null || number.isEmpty() || tsMs <= 0L) {
            if (refs != null && refs.overlay != null) {
                refs.overlay.setTag(UiTheme.TAG_CALL_BIND_KEY, null);
            }
            return 0;
        }
        String key = number + "|" + (tsMs / 60_000L);
        if (refs != null && refs.overlay != null) {
            refs.overlay.setTag(UiTheme.TAG_CALL_BIND_KEY, key);
        }
        ensureLoaded(ctx);
        return lookupFeatures(sFeatureMap, number, tsMs);
    }

    private static void ensureLoaded(Context ctx) {
        if (sLoading) return;
        if (sFeatureMap != null && (SystemClock.uptimeMillis() - sLastLoadMs) < CACHE_TTL_MS) return;
        if (ctx.checkSelfPermission("android.permission.READ_CALL_LOG") != 0) return;
        sLoading = true;
        final Context appCtx = ctx.getApplicationContext();
        new Thread(new Runnable() {
            @Override
            public void run() {
                runBulkQuery(appCtx);
            }
        }, "MikuCallLogBulk").start();
    }

    private static void runBulkQuery(Context ctx) {
        HashMap<String, Integer> map = new HashMap<>(512);
        Cursor c = null;
        try {
            c = ctx.getContentResolver().query(
                CallLog.Calls.CONTENT_URI,
                new String[]{"number", "date", "features"},
                null,
                null,
                "date DESC"
            );
            int count = 0;
            while (c != null && count < BULK_LIMIT && c.moveToNext()) {
                String num = c.getString(0);
                if (num != null && !num.isEmpty()) {
                    long bucket = c.getLong(1) / 60_000L;
                    int raw = c.getInt(2);
                    int bits = ((raw & 4) != 0 ? UiTheme.FEATURE_HD : 0)
                             | ((raw & 8) != 0 ? UiTheme.FEATURE_VOWIFI : 0);
                    String k = num + "|" + bucket;
                    Integer prev = map.get(k);
                    map.put(k, prev != null ? (prev | bits) : bits);
                }
                count++;
            }
        } catch (Throwable ignored) {
        } finally {
            if (c != null) {
                try { c.close(); } catch (Throwable ignored) {}
            }
        }
        sFeatureMap = map;
        sLastLoadMs = SystemClock.uptimeMillis();
        sLoading = false;
        MAIN_HANDLER.post(new Runnable() {
            @Override
            public void run() {
                applyToVisibleRows();
            }
        });
    }

    private static void applyToVisibleRows() {
        Map<String, Integer> map = sFeatureMap;
        ViewGroup rv = ModernUiHelper.getHistoryList();
        if (map == null || rv == null) return;
        int n = rv.getChildCount();
        for (int i = 0; i < n; i++) {
            View child = rv.getChildAt(i);
            if (child == null) continue;
            Object tag = child.getTag(UiTheme.TAG_CALL_ROW_REFS);
            if (!(tag instanceof CallRowRefs)) continue;
            CallRowRefs refs = (CallRowRefs) tag;
            if (refs.overlay == null) continue;
            Object k = refs.overlay.getTag(UiTheme.TAG_CALL_BIND_KEY);
            if (!(k instanceof String)) continue;
            Integer val = map.get(k);
            if (val == null) {
                String ks = (String) k;
                int sep = ks.lastIndexOf('|');
                if (sep > 0) {
                    try {
                        String num = ks.substring(0, sep);
                        long b = Long.parseLong(ks.substring(sep + 1));
                        val = map.get(num + "|" + (b - 1L));
                        if (val == null) val = map.get(num + "|" + (b + 1L));
                    } catch (Throwable ignored) {}
                }
            }
            if (val == null) continue;
            int bits = val;
            boolean nativeWifi = Boolean.TRUE.equals(refs.overlay.getTag(UiTheme.TAG_CALL_WIFI_NATIVE));
            int wifiVis = (nativeWifi || (bits & UiTheme.FEATURE_VOWIFI) != 0) ? View.VISIBLE : View.GONE;
            int hdVis = (bits & UiTheme.FEATURE_HD) != 0 ? View.VISIBLE : View.GONE;
            if (refs.voWifiBadge.getVisibility() != wifiVis) refs.voWifiBadge.setVisibility(wifiVis);
            if (refs.hdBadge.getVisibility() != hdVis) refs.hdBadge.setVisibility(hdVis);
        }
    }

    static void markCallIconColor(ImageView iv, int color) {
        if (iv != null) iv.setTag(UiTheme.TAG_CALL_ICON_COLOR, color);
    }

    private static void resolveItemFields(Object item) {
        if (sItemFieldsResolved || item == null) return;
        sItemFieldsResolved = true;
        try {
            Class<?> cls = item.getClass();
            sFldTitle = cls.getField("d");
            sFldNumber = cls.getField("e");
            sFldTs = cls.getField("k");
        } catch (Throwable ignored) {}
    }

    static void bindNativeCallRow(View view, Object item) {
        if (!(view instanceof ViewGroup)) return;
        ViewGroup row = (ViewGroup) view;
        Context ctx = row.getContext();
        try {
            int rowH = UiTheme.refPx(ctx, UiTheme.REF_CALL_ROW_H);
            int avatarSize = UiTheme.refPx(ctx, UiTheme.REF_AVATAR_SIZE);
            int avatarLeft = UiTheme.refPx(ctx, UiTheme.REF_AVATAR_LEFT);
            int textLeft = UiTheme.refPx(ctx, UiTheme.REF_TEXT_LEFT);
            int rightMargin = Math.max(0, UiTheme.sScreenWidthPx - UiTheme.refPx(ctx, UiTheme.REF_DIVIDER_RIGHT));

            ViewGroup.LayoutParams rlp = row.getLayoutParams();
            if (rlp != null && rlp.height != rowH) {
                rlp.height = rowH;
                row.setLayoutParams(rlp);
            }
            if (row.getMinimumHeight() != rowH) row.setMinimumHeight(rowH);
            if (row.getPaddingLeft() != 0 || row.getPaddingTop() != 0 || row.getPaddingRight() != 0 || row.getPaddingBottom() != 0) {
                row.setPadding(0, 0, 0, 0);
            }
            if (row.getVisibility() != View.VISIBLE) row.setVisibility(View.VISIBLE);

            Object tag = row.getTag(UiTheme.TAG_CALL_ROW_REFS);
            CallRowRefs refs = (tag instanceof CallRowRefs) ? (CallRowRefs) tag : null;
            if (refs == null) {
                refs = createOverlay(row, ctx, textLeft, rightMargin);
                row.setTag(UiTheme.TAG_CALL_ROW_REFS, refs);
            }

            // Size & center avatar
            View avatar = row.findViewById(UiTheme.ID_CALL_AVATAR);
            if (avatar != null) {
                ViewGroup.LayoutParams lp = avatar.getLayoutParams();
                if (lp != null && (lp.width != avatarSize || lp.height != avatarSize)) {
                    lp.width = avatarSize;
                    lp.height = avatarSize;
                    if (lp instanceof ViewGroup.MarginLayoutParams) {
                        ViewGroup.MarginLayoutParams mlp = (ViewGroup.MarginLayoutParams) lp;
                        mlp.leftMargin = avatarLeft;
                        mlp.setMarginStart(avatarLeft);
                    }
                    setConstraintVertCenter(lp);
                    avatar.setLayoutParams(lp);
                }
            }

            // Hide original Truecaller text/badges we replace
            hideOnce(row.findViewById(UiTheme.ID_CALL_AVAIL));
            hideOnce(row.findViewById(UiTheme.ID_CALL_BADGE));
            hideOnce(row.findViewById(UiTheme.ID_CALL_LABEL));
            hideOnce(row.findViewById(UiTheme.ID_CALL_PLAY_BTN));

            View infoBtn = row.findViewById(UiTheme.ID_CALL_ACTION_PRIMARY);
            if (infoBtn instanceof ImageView) {
                ImageView iv = (ImageView) infoBtn;
                if (iv.getVisibility() != View.VISIBLE) iv.setVisibility(View.VISIBLE);
                int infoTint = UiTheme.isDark(ctx) ? COLOR_INFO_DARK : COLOR_INFO_LIGHT;
                if (!Integer.valueOf(infoTint).equals(iv.getTag(UiTheme.TAG_ROW_STYLED))) {
                    iv.setColorFilter(infoTint);
                    iv.setTag(UiTheme.TAG_ROW_STYLED, infoTint);
                }
            }

            TextView origTitle = asTv(row.findViewById(UiTheme.ID_CALL_TITLE));
            TextView origSub = asTv(row.findViewById(UiTheme.ID_CALL_SUBTITLE));
            ImageView origStatus = asIv(row.findViewById(UiTheme.ID_CALL_STATUS_ICON));
            View origWifi = row.findViewById(UiTheme.ID_CALL_WIFI_ICON);

            if (origTitle != null && origTitle.getVisibility() != View.INVISIBLE) origTitle.setVisibility(View.INVISIBLE);
            if (origSub != null && origSub.getVisibility() != View.INVISIBLE) origSub.setVisibility(View.INVISIBLE);
            if (origStatus != null && origStatus.getVisibility() != View.INVISIBLE) origStatus.setVisibility(View.INVISIBLE);
            if (origWifi != null && origWifi.getVisibility() != View.INVISIBLE) origWifi.setVisibility(View.INVISIBLE);

            // Read name, number, timestamp from tf1.o (with View fallback)
            resolveItemFields(item);
            String name = "";
            String number = "";
            long tsMs = 0L;
            if (item != null) {
                try {
                    if (sFldTitle != null) {
                        Object o = sFldTitle.get(item);
                        if (o instanceof String) name = ((String) o).trim();
                    }
                    if (sFldNumber != null) {
                        Object o = sFldNumber.get(item);
                        if (o instanceof String) number = ((String) o).trim();
                    }
                    if (sFldTs != null) tsMs = sFldTs.getLong(item);
                } catch (Throwable ignored) {}
            }
            if (name.isEmpty() && origTitle != null && origTitle.getText() != null) {
                name = origTitle.getText().toString().trim();
            }
            String rawSub = (origSub != null && origSub.getText() != null) ? origSub.getText().toString().trim() : "";
            boolean nativeWifi = (origWifi != null && origWifi.getVisibility() == View.VISIBLE);

            // Determine call direction tint & missed state (muted grey like OnePlus Phone, red on missed, warm orange on spam)
            int iconColor = COLOR_GREY_ICON;
            boolean missed = false;
            if (origStatus != null) {
                Object cTag = origStatus.getTag(UiTheme.TAG_CALL_ICON_COLOR);
                if (cTag instanceof Integer) {
                    int tc = (Integer) cTag;
                    if (tc == 0x7f06008e || tc == 0 || tc == COLOR_RED_ICON || isRed(tc)) {
                        iconColor = COLOR_RED_ICON;
                        missed = true;
                    }
                }
            }

            // Parse subtitle into detail / spam / time using pre-compiled patterns
            String detail = number;
            String spam = "";
            String time = "";
            if (!rawSub.isEmpty()) {
                String[] parts = PAT_SPLIT_DOT.split(rawSub);
                for (int i = 0; i < parts.length; i++) {
                    String p = parts[i].trim();
                    if (p.isEmpty()) continue;
                    String low = p.toLowerCase();
                    if (low.contains("spam") || low.contains("scam") || low.contains("fraud") || low.contains("harass")) {
                        spam = p;
                    } else if (PAT_DATE_TOK.matcher(low).find() || PAT_TIME_TOK.matcher(low).matches()) {
                        time = p;
                    } else if (spam.isEmpty() && detail.isEmpty()) {
                        detail = p;
                    }
                }
                if (time.isEmpty() && spam.isEmpty() && parts.length > 0) {
                    time = parts[parts.length - 1].trim();
                }
            }

            if (!spam.isEmpty() && !missed) {
                iconColor = COLOR_SPAM_ICON;
            }

            // Lock-free bulk feature lookup with recycle-safe tagging
            int feat = getFeaturesTagged(refs, ctx, number, tsMs);
            if (refs.overlay != null) {
                refs.overlay.setTag(UiTheme.TAG_CALL_WIFI_NATIVE, nativeWifi);
            }
            boolean showWifi = nativeWifi || (feat & UiTheme.FEATURE_VOWIFI) != 0;
            boolean showHd = (feat & UiTheme.FEATURE_HD) != 0;

            refs.nameTv.setText(name);
            refs.nameTv.setTextColor(missed ? COLOR_NAME_MISSED : COLOR_NAME_NORMAL);

            if (origStatus != null && origStatus.getDrawable() != null) {
                Drawable.ConstantState cs = origStatus.getDrawable().getConstantState();
                Drawable d = (cs != null ? cs.newDrawable() : origStatus.getDrawable()).mutate();
                d.setTint(iconColor);
                refs.dirIcon.setImageDrawable(d);
                if (refs.dirIcon.getVisibility() != View.VISIBLE) refs.dirIcon.setVisibility(View.VISIBLE);
            } else if (refs.dirIcon.getVisibility() != View.GONE) {
                refs.dirIcon.setVisibility(View.GONE);
            }

            int wifiVis = showWifi ? View.VISIBLE : View.GONE;
            if (refs.voWifiBadge.getVisibility() != wifiVis) refs.voWifiBadge.setVisibility(wifiVis);
            int hdVis = showHd ? View.VISIBLE : View.GONE;
            if (refs.hdBadge.getVisibility() != hdVis) refs.hdBadge.setVisibility(hdVis);

            if (detail.equals(name)) detail = "";
            if (!detail.isEmpty()) {
                refs.detailTv.setText(detail);
                if (refs.detailTv.getVisibility() != View.VISIBLE) refs.detailTv.setVisibility(View.VISIBLE);
            } else if (refs.detailTv.getVisibility() != View.GONE) {
                refs.detailTv.setVisibility(View.GONE);
            }

            if (!spam.isEmpty()) {
                refs.spamTv.setText(spam);
                if (refs.spamTv.getVisibility() != View.VISIBLE) refs.spamTv.setVisibility(View.VISIBLE);
            } else if (refs.spamTv.getVisibility() != View.GONE) {
                refs.spamTv.setVisibility(View.GONE);
            }

            refs.timeTv.setText(time);

            // Guard bringToFront so recycled binds never trigger unnecessary ConstraintLayout relayout
            int childCount = row.getChildCount();
            if (refs.overlay != null && row.indexOfChild(refs.overlay) < childCount - 2) {
                refs.overlay.bringToFront();
                if (infoBtn != null) infoBtn.bringToFront();
            }
        } catch (Throwable ignored) {}
    }

    private static CallRowRefs createOverlay(ViewGroup row, Context ctx, int textLeft, int rightMargin) {
        CallRowRefs r = new CallRowRefs();
        boolean dark = UiTheme.isDark(ctx);
        int divCol = dark ? 0x26FFFFFF : 0x18000000;
        int divLeft = UiTheme.refPx(ctx, UiTheme.REF_DIVIDER_LEFT);
        Drawable divider = new HeaderAndDockViews.NativeRowDividerDrawable(divLeft, rightMargin, divCol);
        try {
            row.setBackground(new RippleDrawable(
                ColorStateList.valueOf(dark ? 0x26FFFFFF : 0x18000000),
                divider,
                new ColorDrawable(Color.WHITE)
            ));
        } catch (Throwable ignored) {
            row.setBackground(divider);
        }
        LinearLayout col = new LinearLayout(ctx);
        col.setOrientation(LinearLayout.VERTICAL);
        col.setGravity(Gravity.CENTER_VERTICAL);
        col.setClipChildren(false);

        TextView nameTv = new TextView(ctx);
        nameTv.setTextSize(TypedValue.COMPLEX_UNIT_PX, UiTheme.refPx(ctx, 40.5f));
        nameTv.setTypeface(UiTheme.font(500));
        nameTv.setSingleLine(true);
        nameTv.setEllipsize(TextUtils.TruncateAt.END);
        nameTv.setTextColor(COLOR_NAME_NORMAL);
        col.addView(nameTv, new LinearLayout.LayoutParams(
            ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT
        ));

        LinearLayout subRow = new LinearLayout(ctx);
        subRow.setOrientation(LinearLayout.HORIZONTAL);
        subRow.setGravity(Gravity.CENTER_VERTICAL);

        ImageView dirIcon = new ImageView(ctx);
        int iconSz = UiTheme.refPx(ctx, 30.0f);
        LinearLayout.LayoutParams dirLp = new LinearLayout.LayoutParams(iconSz, iconSz);
        dirLp.rightMargin = UiTheme.dp(ctx, 5);
        subRow.addView(dirIcon, dirLp);

        TextView wifi = makeBadge(ctx, "Vo\nWiFi", 16.0f, false);
        LinearLayout.LayoutParams wifiLp = new LinearLayout.LayoutParams(
            ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT
        );
        wifiLp.rightMargin = UiTheme.dp(ctx, 4);
        subRow.addView(wifi, wifiLp);

        TextView hd = makeBadge(ctx, "HD", 19.5f, true);
        LinearLayout.LayoutParams hdLp = new LinearLayout.LayoutParams(
            ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT
        );
        hdLp.rightMargin = UiTheme.dp(ctx, 5);
        subRow.addView(hd, hdLp);

        TextView detailTv = new TextView(ctx);
        detailTv.setTextSize(TypedValue.COMPLEX_UNIT_PX, UiTheme.refPx(ctx, 33.5f));
        detailTv.setTypeface(UiTheme.font(400));
        detailTv.setTextColor(COLOR_SUBTITLE);
        detailTv.setSingleLine(true);
        detailTv.setEllipsize(TextUtils.TruncateAt.END);
        subRow.addView(detailTv, new LinearLayout.LayoutParams(
            ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT
        ));

        FrameLayout overlay = new FrameLayout(ctx);
        overlay.setClipChildren(false);
        overlay.setClipToPadding(false);

        LinearLayout.LayoutParams subLp = new LinearLayout.LayoutParams(
            ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT
        );
        subLp.topMargin = UiTheme.dp(ctx, 2);
        col.addView(subRow, subLp);

        TextView spamTv = new TextView(ctx);
        spamTv.setTextSize(TypedValue.COMPLEX_UNIT_PX, UiTheme.refPx(ctx, 31.0f));
        spamTv.setTypeface(UiTheme.font(400));
        spamTv.setTextColor(COLOR_SPAM);
        spamTv.setSingleLine(true);
        spamTv.setVisibility(View.GONE);
        col.addView(spamTv, new LinearLayout.LayoutParams(
            ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT
        ));

        int colRightPad = rightMargin + UiTheme.refPx(ctx, 224.0f);
        col.setPadding(textLeft, 0, colRightPad, 0);
        overlay.addView(col, new FrameLayout.LayoutParams(
            ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT
        ));

        TextView timeTv = new TextView(ctx);
        timeTv.setTextSize(TypedValue.COMPLEX_UNIT_PX, UiTheme.refPx(ctx, 32.0f));
        timeTv.setTypeface(UiTheme.font(400));
        timeTv.setTextColor(COLOR_TIME);
        timeTv.setSingleLine(true);
        FrameLayout.LayoutParams tLp = new FrameLayout.LayoutParams(
            ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT,
            Gravity.END | Gravity.CENTER_VERTICAL
        );
        tLp.rightMargin = rightMargin + UiTheme.refPx(ctx, 128.0f);
        overlay.addView(timeTv, tLp);

        row.addView(overlay, new ViewGroup.LayoutParams(
            ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT
        ));

        r.overlay = overlay;
        r.nameTv = nameTv;
        r.dirIcon = dirIcon;
        r.voWifiBadge = wifi;
        r.hdBadge = hd;
        r.detailTv = detailTv;
        r.spamTv = spamTv;
        r.timeTv = timeTv;
        return r;
    }

    private static TextView makeBadge(Context ctx, String text, float refSize, boolean boxed) {
        TextView tv = new TextView(ctx);
        tv.setText(text);
        tv.setTextColor(COLOR_BADGE);
        tv.setTypeface(UiTheme.font(600));
        tv.setTextSize(TypedValue.COMPLEX_UNIT_PX, UiTheme.refPx(ctx, refSize));
        tv.setGravity(Gravity.CENTER);
        tv.setLineSpacing(0.0f, 0.85f);
        if (boxed) {
            GradientDrawable gd = new GradientDrawable();
            gd.setCornerRadius(UiTheme.dp(ctx, 2));
            gd.setStroke(Math.max(1, Math.round(UiTheme.sDensity * 0.7f)), COLOR_BADGE);
            gd.setColor(Color.TRANSPARENT);
            tv.setBackground(gd);
            int ph = UiTheme.dp(ctx, 3);
            tv.setPadding(ph, 0, ph, 0);
        }
        tv.setVisibility(View.GONE);
        return tv;
    }

    private static void setConstraintVertCenter(ViewGroup.LayoutParams lp) {
        try {
            Class<?> c = lp.getClass();
            c.getField("topToTop").setInt(lp, 0);
            c.getField("bottomToBottom").setInt(lp, 0);
        } catch (Throwable ignored) {}
    }

    private static void hideOnce(View v) {
        if (v != null && v.getVisibility() != View.GONE) v.setVisibility(View.GONE);
    }

    private static TextView asTv(View v) {
        return v instanceof TextView ? (TextView) v : null;
    }

    private static ImageView asIv(View v) {
        return v instanceof ImageView ? (ImageView) v : null;
    }

    private static boolean isRed(int c) {
        return Color.red(c) > 180 && Color.green(c) < 120 && Color.blue(c) < 120;
    }

    private static boolean isGreen(int c) {
        return Color.green(c) > 140 && Color.red(c) < 130;
    }

    private static boolean isBlue(int c) {
        return Color.blue(c) > 160 && Color.red(c) < 130;
    }

    private static final class CallRowRefs {
        View overlay;
        TextView nameTv;
        ImageView dirIcon;
        TextView voWifiBadge;
        TextView hdBadge;
        TextView detailTv;
        TextView spamTv;
        TextView timeTv;
    }
}
