package com.miku.tc;

import android.content.Context;
import android.content.res.ColorStateList;
import android.database.Cursor;
import android.graphics.Color;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.LayerDrawable;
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
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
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
    private static final int COLOR_NAME_MISSED = 0xFFFF5B55;
    private static final int COLOR_SUBTITLE = 0xFF959595;
    private static final int COLOR_TIME = 0xFF929292;
    private static final int COLOR_SPAM = 0xFFEE7E22;
    private static final int COLOR_SPAM_ICON = 0xFFE88539;
    private static final int COLOR_BADGE = 0xFF808080;
    private static final int COLOR_INFO_DARK = 0xFF8B8B8B;
    private static final int COLOR_INFO_LIGHT = 0xFF6B6E75;
    private static final int COLOR_RED_ICON = 0xFFFF5B55;
    private static final int COLOR_GREY_ICON = 0xFF808080;

    private static final int BULK_LIMIT = 2000;
    private static final long CACHE_TTL_MS = 30_000L;

    private static final Pattern PAT_SPLIT_DOT = Pattern.compile("\\s*[·•]\\s*");
    private static final Pattern PAT_COUNT_ONLY = Pattern.compile("\\(\\d+\\)");
    private static final Pattern PAT_DATE_TOK = Pattern.compile(
        "\\b(am|pm|yesterday|today|mon|tue|wed|thu|fri|sat|sun|jan|feb|mar|apr|may|jun|jul|aug|sep|oct|nov|dec)\\b"
    );
    private static final Pattern PAT_TIME_TOK = Pattern.compile("\\d{1,2}:\\d{2}.*");
    private static final SimpleDateFormat FMT_TIME = new SimpleDateFormat("h:mm a", Locale.US);
    private static final SimpleDateFormat FMT_DATE = new SimpleDateFormat("dd/MM/yy", Locale.US);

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
    private static Field sFldSearchKey;
    private static Field sFldNormNumber;
    private static Field sFldTs;

    // Async bulk CallLog features + type cache (packed: (callType << 8) | featureBits)
    private static volatile Map<String, Integer> sMetaMap;
    private static volatile boolean sLoading;
    private static volatile long sLastLoadMs;
    private static final Handler MAIN_HANDLER = new Handler(Looper.getMainLooper());

    private CallLogController() {}

    static boolean isMissedOnly() {
        return sMissedOnly;
    }

    static List<?> onCallsListUpdated(Object model, List<?> list) {
        if (list == null) return null;
        if (list == sMissedList) {
            return sMissedOnly ? sMissedList : (sAllList != null ? sAllList : list);
        }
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
            // Don't clobber the cached All list if Truecaller re-emits the already-filtered Missed list
            if (sMissedOnly && sAllList != null && all.size() == missed.size() && sAllList.size() > missed.size()) {
                return sMissedList != null ? sMissedList : missed;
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
        return getMetaTagged(null, ctx, number, tsMs) & 0xFF;
    }

    private static String normalizeNumberKey(String number) {
        if (number == null || number.isEmpty()) return "";
        int len = number.length();
        StringBuilder sb = new StringBuilder(len);
        for (int i = 0; i < len; i++) {
            char c = number.charAt(i);
            if (c >= '0' && c <= '9') sb.append(c);
        }
        int dLen = sb.length();
        if (dLen == 0) return "";
        return dLen > 10 ? sb.substring(dLen - 10) : sb.toString();
    }

    private static int lookupMeta(Map<String, Integer> map, String normNum, long tsMs) {
        if (map == null || normNum.isEmpty() || tsMs <= 0L) return 0;
        long bucket = tsMs / 60_000L;
        Integer v = map.get(normNum + "|" + bucket);
        if (v != null) return v;
        v = map.get(normNum + "|" + (bucket - 1L));
        if (v != null) return v;
        v = map.get(normNum + "|" + (bucket + 1L));
        return v != null ? v : 0;
    }

    private static int getMetaTagged(CallRowRefs refs, Context ctx, String number, long tsMs) {
        String normNum = normalizeNumberKey(number);
        if (ctx == null || normNum.isEmpty() || tsMs <= 0L) {
            if (refs != null && refs.overlay != null) {
                refs.overlay.setTag(UiTheme.TAG_CALL_BIND_KEY, null);
            }
            return 0;
        }
        String key = normNum + "|" + (tsMs / 60_000L);
        if (refs != null && refs.overlay != null) {
            refs.overlay.setTag(UiTheme.TAG_CALL_BIND_KEY, key);
        }
        ensureLoaded(ctx);
        return lookupMeta(sMetaMap, normNum, tsMs);
    }

    private static void ensureLoaded(Context ctx) {
        if (sLoading) return;
        if (sMetaMap != null && (SystemClock.uptimeMillis() - sLastLoadMs) < CACHE_TTL_MS) return;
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
        HashMap<String, Integer> map = new HashMap<>(1024);
        Cursor c = null;
        try {
            c = ctx.getContentResolver().query(
                CallLog.Calls.CONTENT_URI,
                new String[]{"number", "date", "features", "type"},
                null,
                null,
                "date DESC"
            );
            int count = 0;
            while (c != null && count < BULK_LIMIT && c.moveToNext()) {
                String normNum = normalizeNumberKey(c.getString(0));
                if (!normNum.isEmpty()) {
                    long bucket = c.getLong(1) / 60_000L;
                    int raw = c.getInt(2);
                    int cType = c.getInt(3);
                    int bits = ((raw & 0x4) != 0 ? UiTheme.FEATURE_HD : 0)
                             | ((raw & 0x8) != 0 ? UiTheme.FEATURE_VOWIFI : 0)
                             | ((raw & 0x40) != 0 ? UiTheme.FEATURE_VOLTE : 0)
                             | ((raw & 0x1000000) != 0 ? UiTheme.FEATURE_VO5G : 0);
                    String k = normNum + "|" + bucket;
                    Integer prev = map.get(k);
                    if (prev == null) {
                        map.put(k, ((cType & 0xFFFF) << 8) | bits);
                    } else {
                        // Keep most recent callType (rows sorted date DESC), OR feature bits
                        int keepType = prev & ~0xFF;
                        map.put(k, keepType | (prev & 0xFF) | bits);
                    }
                }
                count++;
            }
        } catch (Throwable ignored) {
        } finally {
            if (c != null) {
                try { c.close(); } catch (Throwable ignored) {}
            }
        }
        sMetaMap = map;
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
        Map<String, Integer> map = sMetaMap;
        ViewGroup rv = ModernUiHelper.getHistoryList();
        if (map == null || rv == null) return;
        Context ctx = rv.getContext();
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
            int packed = val;
            int bits = packed & 0xFF;
            int cType = (packed >>> 8) & 0xFFFF;
            boolean nativeWifi = Boolean.TRUE.equals(refs.overlay.getTag(UiTheme.TAG_CALL_WIFI_NATIVE));
            applyRowState(refs, ctx, cType, bits, nativeWifi, refs.fallbackMissed);
        }
    }

    private static void applyRowState(CallRowRefs refs, Context ctx, int callType, int bits, boolean nativeWifi, boolean fallbackMissed) {
        boolean isWifi = nativeWifi || (bits & UiTheme.FEATURE_VOWIFI) != 0 || callType == 100 || callType == 101;
        boolean missed = (callType == 3 || callType == 5 || callType == 6) || (callType == 0 && fallbackMissed) || ((callType == 51 || callType == 52) && fallbackMissed);
        boolean outgoing = (callType == 2 || callType == 100);

        int arrowKind;
        if (isWifi) {
            arrowKind = missed
                ? HeaderAndDockViews.CallArrowDrawable.MISSED_WIFI
                : (outgoing ? HeaderAndDockViews.CallArrowDrawable.OUTGOING_WIFI : HeaderAndDockViews.CallArrowDrawable.INCOMING_WIFI);
        } else {
            arrowKind = missed
                ? HeaderAndDockViews.CallArrowDrawable.MISSED
                : (outgoing ? HeaderAndDockViews.CallArrowDrawable.OUTGOING : HeaderAndDockViews.CallArrowDrawable.INCOMING);
        }
        int iconColor = missed ? COLOR_RED_ICON : COLOR_GREY_ICON;
        refs.nameTv.setTextColor(missed ? COLOR_NAME_MISSED : COLOR_NAME_NORMAL);

        int arrowKey = (arrowKind << 24) ^ (iconColor & 0xFFFFFF);
        if (refs.arrowKey != arrowKey) {
            refs.arrowKey = arrowKey;
            refs.dirIcon.setImageDrawable(new HeaderAndDockViews.CallArrowDrawable(arrowKind, iconColor));
            ViewGroup.LayoutParams dlp = refs.dirIcon.getLayoutParams();
            int targetW = UiTheme.refPx(ctx, isWifi ? 35.0f : 26.0f);
            int targetH = UiTheme.refPx(ctx, isWifi ? 27.0f : 26.0f);
            if (dlp != null && (dlp.width != targetW || dlp.height != targetH)) {
                dlp.width = targetW;
                dlp.height = targetH;
                refs.dirIcon.setLayoutParams(dlp);
            }
        }
        if (refs.dirIcon.getVisibility() != View.VISIBLE) refs.dirIcon.setVisibility(View.VISIBLE);

        String voBottom = null;
        if (isWifi) {
            voBottom = "WiFi";
        } else if ((bits & UiTheme.FEATURE_VO5G) != 0) {
            voBottom = "5G";
        } else if ((bits & UiTheme.FEATURE_VOLTE) != 0) {
            voBottom = "LTE";
        }
        if (voBottom != null) {
            if (!voBottom.equals(refs.voTag)) {
                refs.voTag = voBottom;
                refs.voBadge.setImageDrawable(new HeaderAndDockViews.VoBadgeDrawable(ctx, "Vo", voBottom, COLOR_BADGE));
            }
            if (refs.voBadge.getVisibility() != View.VISIBLE) refs.voBadge.setVisibility(View.VISIBLE);
        } else if (refs.voBadge.getVisibility() != View.GONE) {
            refs.voBadge.setVisibility(View.GONE);
        }
        int hdVis = (bits & UiTheme.FEATURE_HD) != 0 ? View.VISIBLE : View.GONE;
        if (refs.hdBadge.getVisibility() != hdVis) refs.hdBadge.setVisibility(hdVis);
    }

    private static String formatCallDate(long tsMs) {
        if (tsMs <= 0L) return "";
        if (tsMs < 1_000_000_000_000L) tsMs *= 1000L;
        Calendar now = Calendar.getInstance();
        Calendar cal = Calendar.getInstance();
        cal.setTimeInMillis(tsMs);
        int ny = now.get(Calendar.YEAR), nd = now.get(Calendar.DAY_OF_YEAR);
        int cy = cal.get(Calendar.YEAR), cd = cal.get(Calendar.DAY_OF_YEAR);
        if (ny == cy && nd == cd) {
            synchronized (FMT_TIME) {
                return FMT_TIME.format(new Date(tsMs)).toLowerCase(Locale.US);
            }
        }
        Calendar yest = Calendar.getInstance();
        yest.add(Calendar.DAY_OF_YEAR, -1);
        if (yest.get(Calendar.YEAR) == cy && yest.get(Calendar.DAY_OF_YEAR) == cd) {
            return "Yesterday";
        }
        synchronized (FMT_DATE) {
            return FMT_DATE.format(new Date(tsMs));
        }
    }

    static void markCallIconColor(ImageView iv, int color) {
        if (iv != null) iv.setTag(UiTheme.TAG_CALL_ICON_COLOR, color);
    }

    static void styleInfoButton(ImageView iv) {
        if (iv == null) return;
        Context ctx = iv.getContext();
        boolean dark = UiTheme.isDark(ctx);
        int infoTint = dark ? COLOR_INFO_DARK : COLOR_INFO_LIGHT;
        if (iv.getVisibility() != View.VISIBLE) iv.setVisibility(View.VISIBLE);
        if (!(iv.getDrawable() instanceof HeaderAndDockViews.InfoCircleDrawable)
                || !Integer.valueOf(infoTint).equals(iv.getTag(UiTheme.TAG_ROW_STYLED))) {
            iv.clearColorFilter();
            iv.setImageTintList(null);
            iv.setScaleType(ImageView.ScaleType.CENTER);
            iv.setScaleX(1.0f);
            iv.setScaleY(1.0f);
            iv.setImageDrawable(new HeaderAndDockViews.InfoCircleDrawable(ctx, infoTint));
            // Subtle, tight circular ripple centered on (i) so it never spills onto date/edge
            int rSz = UiTheme.refPx(ctx, 64.0f);
            GradientDrawable mask = new GradientDrawable();
            mask.setShape(GradientDrawable.OVAL);
            mask.setColor(0xFFFFFFFF);
            LayerDrawable maskLayer = new LayerDrawable(new Drawable[]{mask});
            maskLayer.setLayerGravity(0, Gravity.CENTER);
            maskLayer.setLayerSize(0, rSz, rSz);
            RippleDrawable rd = new RippleDrawable(
                ColorStateList.valueOf(dark ? 0x1AFFFFFF : 0x12000000),
                null,
                maskLayer
            );
            rd.setRadius(rSz / 2);
            iv.setBackground(rd);
            iv.setTag(UiTheme.TAG_ROW_STYLED, infoTint);
        }
    }

    private static void resolveItemFields(Object item) {
        if (sItemFieldsResolved || item == null) return;
        sItemFieldsResolved = true;
        try {
            Class<?> cls = item.getClass();
            sFldTitle = cls.getField("d");
            sFldSearchKey = cls.getField("e");
            sFldNormNumber = cls.getField("f");
            sFldTs = cls.getField("k");
        } catch (Throwable ignored) {}
    }

    static void bindNativeCallRow(View view, Object item) {
        if (!(view instanceof ViewGroup)) return;
        ViewGroup row = (ViewGroup) view;
        Context ctx = row.getContext();
        try {
            int rowH = UiTheme.refPx(ctx, UiTheme.REF_CALL_ROW_H);
            int avatarSize = UiTheme.refPx(ctx, UiTheme.REF_AVATAR_BOX);
            int avatarLeft = UiTheme.refPx(ctx, UiTheme.REF_AVATAR_BOX_LEFT);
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
                styleInfoButton((ImageView) infoBtn);
            }

            TextView origTitle = asTv(row.findViewById(UiTheme.ID_CALL_TITLE));
            TextView origSub = asTv(row.findViewById(UiTheme.ID_CALL_SUBTITLE));
            ImageView origStatus = asIv(row.findViewById(UiTheme.ID_CALL_STATUS_ICON));
            View origWifi = row.findViewById(UiTheme.ID_CALL_WIFI_ICON);

            if (origTitle != null && origTitle.getVisibility() != View.INVISIBLE) origTitle.setVisibility(View.INVISIBLE);
            if (origSub != null && origSub.getVisibility() != View.INVISIBLE) origSub.setVisibility(View.INVISIBLE);
            if (origStatus != null && origStatus.getVisibility() != View.INVISIBLE) origStatus.setVisibility(View.INVISIBLE);
            if (origWifi != null && origWifi.getVisibility() != View.INVISIBLE) origWifi.setVisibility(View.INVISIBLE);

            // Read name, normalized number, timestamp from tf1.o (with View fallback)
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
                    if (sFldNormNumber != null) {
                        Object o = sFldNormNumber.get(item);
                        if (o instanceof String) number = ((String) o).trim();
                    }
                    if (number.isEmpty() && sFldSearchKey != null) {
                        Object o = sFldSearchKey.get(item);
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

            // Fallback missed detection from Truecaller status icon color (for rows outside bulk window)
            boolean fallbackMissed = false;
            if (origStatus != null) {
                Object cTag = origStatus.getTag(UiTheme.TAG_CALL_ICON_COLOR);
                if (cTag instanceof Integer) {
                    int tc = (Integer) cTag;
                    if (tc == 0x7f06008e || tc == 0 || tc == COLOR_RED_ICON || isRed(tc)) {
                        fallbackMissed = true;
                    }
                }
            }
            refs.fallbackMissed = fallbackMissed;

            // Parse subtitle into detail / spam / fallback time using pre-compiled patterns
            String detail = number;
            String spam = "";
            String time = formatCallDate(tsMs);
            String parsedTime = "";
            if (!rawSub.isEmpty()) {
                String[] parts = PAT_SPLIT_DOT.split(rawSub);
                for (int i = 0; i < parts.length; i++) {
                    String p = parts[i].trim();
                    if (p.isEmpty() || PAT_COUNT_ONLY.matcher(p).matches()) continue;
                    String low = p.toLowerCase();
                    if (low.contains("spam") || low.contains("scam") || low.contains("fraud") || low.contains("harass")) {
                        spam = p;
                    } else if (PAT_DATE_TOK.matcher(low).find() || PAT_TIME_TOK.matcher(low).matches()) {
                        parsedTime = p;
                    } else if (spam.isEmpty() && detail.isEmpty()) {
                        detail = p;
                    }
                }
            }
            if (time.isEmpty()) time = parsedTime;

            // Lock-free bulk CallLog type + feature lookup with recycle-safe tagging
            int packed = getMetaTagged(refs, ctx, number, tsMs);
            int feat = packed & 0xFF;
            int callType = (packed >>> 8) & 0xFFFF;
            if (refs.overlay != null) {
                refs.overlay.setTag(UiTheme.TAG_CALL_WIFI_NATIVE, nativeWifi);
            }

            refs.nameTv.setText(name);
            applyRowState(refs, ctx, callType, feat, nativeWifi, fallbackMissed);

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
        int iconSz = UiTheme.refPx(ctx, 26.0f);
        LinearLayout.LayoutParams dirLp = new LinearLayout.LayoutParams(iconSz, iconSz);
        dirLp.rightMargin = UiTheme.refPx(ctx, 18.0f);
        subRow.addView(dirIcon, dirLp);

        ImageView voBadge = new ImageView(ctx);
        voBadge.setScaleType(ImageView.ScaleType.CENTER_INSIDE);
        LinearLayout.LayoutParams voLp = new LinearLayout.LayoutParams(
            ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT
        );
        voLp.rightMargin = UiTheme.refPx(ctx, 10.0f);
        voBadge.setVisibility(View.GONE);
        subRow.addView(voBadge, voLp);

        ImageView hd = new ImageView(ctx);
        hd.setImageDrawable(new HeaderAndDockViews.HdPillDrawable(ctx, COLOR_BADGE, dark ? 0xFF000000 : 0xFFFFFFFF));
        LinearLayout.LayoutParams hdLp = new LinearLayout.LayoutParams(
            ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT
        );
        hdLp.rightMargin = UiTheme.refPx(ctx, 10.0f);
        hd.setVisibility(View.GONE);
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

        // Horizontal LinearLayout guarantees long names ellipsize BEFORE the date (zero collision!)
        LinearLayout overlay = new LinearLayout(ctx);
        overlay.setOrientation(LinearLayout.HORIZONTAL);
        overlay.setGravity(Gravity.CENTER_VERTICAL);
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

        col.setPadding(textLeft, 0, UiTheme.dp(ctx, 10), 0);
        overlay.addView(col, new LinearLayout.LayoutParams(
            0, ViewGroup.LayoutParams.MATCH_PARENT, 1.0f
        ));

        TextView timeTv = new TextView(ctx);
        timeTv.setTextSize(TypedValue.COMPLEX_UNIT_PX, UiTheme.refPx(ctx, 32.0f));
        timeTv.setTypeface(UiTheme.font(400));
        timeTv.setTextColor(COLOR_TIME);
        timeTv.setSingleLine(true);
        LinearLayout.LayoutParams tLp = new LinearLayout.LayoutParams(
            ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT
        );
        tLp.rightMargin = rightMargin + UiTheme.refPx(ctx, 124.0f);
        overlay.addView(timeTv, tLp);

        row.addView(overlay, new ViewGroup.LayoutParams(
            ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT
        ));

        r.overlay = overlay;
        r.nameTv = nameTv;
        r.dirIcon = dirIcon;
        r.voBadge = voBadge;
        r.hdBadge = hd;
        r.detailTv = detailTv;
        r.spamTv = spamTv;
        r.timeTv = timeTv;
        return r;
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
        ImageView voBadge;
        ImageView hdBadge;
        TextView detailTv;
        TextView spamTv;
        TextView timeTv;
        String voTag;
        int arrowKey;
        boolean fallbackMissed;
    }
}
