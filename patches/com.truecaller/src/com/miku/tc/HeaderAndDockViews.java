package com.miku.tc;

import android.animation.ValueAnimator;
import android.app.Activity;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PixelFormat;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.TextView;

/**
 * Clean UI components matching the native OnePlus Phone glass aesthetic:
 * - NativeHeaderView (collapsing bold Calls/Contacts titles, tap-only All/Missed
 *   segmented glass pill, blurred circular Search/More buttons, live Contacts count)
 * - DockActiveCapsuleView (smoothly sliding liquid-glass highlight inside dock pill)
 * - DockTabIconDrawable, VectorIconDrawable, ProfileCircleDrawable, NativeRowDividerDrawable
 * - AzIndexView (Contacts A-Z fast scroll rail)
 */
final class HeaderAndDockViews {
    private HeaderAndDockViews() {}

    static final class NativeHeaderView extends FrameLayout {
        private final Activity activity;
        private final TextView titleTv;
        private final TextView countTv;
        private final BlurEngine.BackdropGlassFrame filterPill;
        private final View filterThumb;
        private final TextView allLabel;
        private final TextView missedLabel;
        private final BlurEngine.BackdropGlassFrame searchBtn;
        private final BlurEngine.BackdropGlassFrame moreBtn;
        private final ColorOsPhysics.TouchMotionController searchMotion;
        private final ColorOsPhysics.TouchMotionController moreMotion;
        private final ColorOsPhysics.TouchMotionController filterMotion;
        private final int touchSlop;
        private boolean segDragging;
        private float segDownRawX;
        private boolean segSwitchedDuringDrag;

        private int activeTab = -1;
        private int lastCount = -1;
        private int countTick;
        private float lastCollapse = -1.0f;
        private int lastTitleH = -1;
        private float displayP = -1.0f;
        private long lastFrameNs;
        private boolean missedSelected;
        private float pillProgress; // 0 = All, 1 = Missed
        private final ColorOsPhysics.Spring thumbPosSpring;
        private final ColorOsPhysics.Spring thumbScaleSpring;
        private int thumbShiftPx;

        NativeHeaderView(final Activity activity, View blurSrc) {
            super(activity);
            this.activity = activity;
            setClipChildren(false);
            setClipToPadding(false);

            boolean dark = UiTheme.isDark(activity);
            int fg = dark ? 0xFFF3F3F3 : 0xFF14161A;
            int iconFg = dark ? 0xE6FFFFFF : 0xE6000000; // stock ?couiColorLabelPrimary
            int sub = dark ? 0xFF929292 : 0xFF5C6370;
            touchSlop = android.view.ViewConfiguration.get(activity).getScaledTouchSlop();

            titleTv = new TextView(activity);
            titleTv.setTextColor(fg);
            titleTv.setTypeface(UiTheme.font(700));
            titleTv.setTextSize(TypedValue.COMPLEX_UNIT_PX, UiTheme.refPx(activity, 82.0f));
            titleTv.setLetterSpacing(-0.02f);
            titleTv.setSingleLine(true);
            titleTv.setIncludeFontPadding(false);
            addView(titleTv, new LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT));

            countTv = new TextView(activity);
            countTv.setTextColor(sub);
            countTv.setTypeface(UiTheme.font(400));
            countTv.setTextSize(TypedValue.COMPLEX_UNIT_PX, UiTheme.refPx(activity, 29.0f));
            countTv.setSingleLine(true);
            countTv.setVisibility(GONE);
            addView(countTv, new LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT));

            // Segmented All / Missed pill (tap or slide-to-switch, ColorOS physics + spotlight)
            int btnSz = UiTheme.refPx(activity, UiTheme.REF_HEADER_BTN_SIZE);
            int pillW = UiTheme.refPx(activity, 312.0f);
            filterPill = new BlurEngine.BackdropGlassFrame(activity, blurSrc, false, btnSz * 0.5f);
            filterPill.setSurface(BlurEngine.SURFACE_SEGMENT);
            filterPill.setSpotlight(new BlurEngine.SurfaceSpotlightDrawable(
                    activity, true, 0.15f, 0.15f, 100.0f, 500.0f, btnSz * 0.5f));
            filterThumb = new View(activity);
            GradientDrawable thumbBg = new GradientDrawable();
            // Stock active segment thumb: #33FFFFFF over #1F1F1F -> #4C4C4C, ZERO border
            thumbBg.setColor(dark ? 0x33FFFFFF : 0xB2FFFFFF);
            thumbBg.setCornerRadius((btnSz - UiTheme.dp(activity, 8)) * 0.5f);
            filterThumb.setBackground(thumbBg);
            int thumbPad = UiTheme.dp(activity, 4);
            int halfW = (pillW - thumbPad * 2) / 2;
            thumbShiftPx = halfW;
            LayoutParams tlp = new LayoutParams(halfW, btnSz - thumbPad * 2, Gravity.START | Gravity.CENTER_VERTICAL);
            tlp.leftMargin = thumbPad;
            filterPill.addView(filterThumb, tlp);

            allLabel = makeSegLabel(activity, "All", true);
            missedLabel = makeSegLabel(activity, "Missed", false);
            LayoutParams alp = new LayoutParams(halfW, ViewGroup.LayoutParams.MATCH_PARENT, Gravity.START | Gravity.CENTER_VERTICAL);
            alp.leftMargin = thumbPad;
            LayoutParams mlp = new LayoutParams(halfW, ViewGroup.LayoutParams.MATCH_PARENT, Gravity.END | Gravity.CENTER_VERTICAL);
            mlp.rightMargin = thumbPad;
            filterPill.addView(allLabel, alp);
            filterPill.addView(missedLabel, mlp);

            // Stock COUISegmentButtonLayout fluid thumb: shrinks to 0.90 on hold, follows finger while dragging,
            // springs back to target half (r=0.40, b=0.10) and full scale on release.
            thumbPosSpring = new ColorOsPhysics.Spring(
                    0.0f, ColorOsPhysics.responseToStiffness(0.40f), ColorOsPhysics.bounceToDamping(0.10f), 0.001f,
                    new ColorOsPhysics.Spring.Out() {
                        @Override public void set(float v) { applyThumbVisual(v); }
                    });
            thumbScaleSpring = new ColorOsPhysics.Spring(
                    1.0f, ColorOsPhysics.responseToStiffness(0.25f), ColorOsPhysics.bounceToDamping(0.0f), 0.001f,
                    new ColorOsPhysics.Spring.Out() {
                        @Override public void set(float v) {
                            filterThumb.setScaleX(v);
                            filterThumb.setScaleY(v);
                        }
                    });

            filterMotion = new ColorOsPhysics.TouchMotionController(activity, filterPill, new Runnable() {
                @Override public void run() {
                    filterMotion.applyTo(filterPill, 1.0f, 0.0f, 1.0f);
                    filterPill.invalidate();
                }
            });
            OnTouchListener segTouch = new OnTouchListener() {
                private float pillRestLeft() {
                    int[] loc = new int[2];
                    if (filterPill.getParent() instanceof View) {
                        ((View) filterPill.getParent()).getLocationOnScreen(loc);
                        return loc[0] + filterPill.getLeft();
                    }
                    filterPill.getLocationOnScreen(loc);
                    return loc[0];
                }

                private float dragFrac(float rawX) {
                    float pillWLive = Math.max(1.0f, filterPill.getWidth());
                    // Map finger x inside [0.25, 0.75] pill width to [0, 1] thumb position (clamped smoothly)
                    float rel = (rawX - pillRestLeft()) / pillWLive;
                    return Math.max(0.0f, Math.min(1.0f, (rel - 0.25f) / 0.50f));
                }

                @Override
                public boolean onTouch(View v, MotionEvent e) {
                    int a = e.getActionMasked();
                    if (a == MotionEvent.ACTION_DOWN) {
                        if (getParent() != null) getParent().requestDisallowInterceptTouchEvent(true);
                        segDragging = false;
                        segSwitchedDuringDrag = false;
                        segDownRawX = e.getRawX();
                        // Shrink fluid immediately on hold
                        thumbScaleSpring.tuneResponseBounce(0.22f, 0.0f);
                        thumbScaleSpring.to(0.90f);
                    } else if (a == MotionEvent.ACTION_MOVE) {
                        if (!segDragging && Math.abs(e.getRawX() - segDownRawX) > touchSlop) {
                            segDragging = true;
                        }
                        if (segDragging) {
                            float frac = dragFrac(e.getRawX());
                            // Follow finger smoothly while held
                            thumbPosSpring.tuneResponseBounce(0.14f, 0.0f);
                            thumbPosSpring.to(frac);
                        }
                    } else if (a == MotionEvent.ACTION_UP) {
                        boolean onMissed = dragFrac(e.getRawX()) >= 0.5f;
                        // Spring fluid back to full size and target slot
                        thumbScaleSpring.tuneResponseBounce(0.45f, 0.25f);
                        thumbScaleSpring.to(1.0f);
                        thumbPosSpring.tuneResponseBounce(0.40f, 0.10f);
                        thumbPosSpring.to(onMissed ? 1.0f : 0.0f);
                        if (onMissed != missedSelected) {
                            switchCallsFilter(onMissed);
                        }
                        segDragging = false;
                        segSwitchedDuringDrag = false;
                        filterMotion.onTouch(e);
                        return true;
                    } else if (a == MotionEvent.ACTION_CANCEL) {
                        thumbScaleSpring.tuneResponseBounce(0.45f, 0.25f);
                        thumbScaleSpring.to(1.0f);
                        thumbPosSpring.tuneResponseBounce(0.40f, 0.10f);
                        thumbPosSpring.to(missedSelected ? 1.0f : 0.0f);
                        segDragging = false;
                        segSwitchedDuringDrag = false;
                    }
                    filterMotion.onTouch(e);
                    return true;
                }
            };
            filterPill.setOnTouchListener(segTouch);
            allLabel.setOnTouchListener(segTouch);
            missedLabel.setOnTouchListener(segTouch);
            addView(filterPill, new LayoutParams(pillW, btnSz));

            // Circular Search button (stock TYPE_FRAMEWORK_TOP_BAR_BLUR + #E6FFFFFF icon + ColorOS physics)
            searchBtn = new BlurEngine.BackdropGlassFrame(activity, blurSrc, true, btnSz * 0.5f);
            searchBtn.setSurface(BlurEngine.SURFACE_TOP_BTN);
            searchBtn.setSpotlight(new BlurEngine.SurfaceSpotlightDrawable(
                    activity, true, 0.15f, 0.15f, 100.0f, 500.0f, btnSz * 0.5f));
            ImageView sIcon = new ImageView(activity);
            sIcon.setImageDrawable(new VectorIconDrawable(VectorIconDrawable.SEARCH, iconFg));
            int isz = UiTheme.refPx(activity, 46.0f);
            searchBtn.addView(sIcon, new LayoutParams(isz, isz, Gravity.CENTER));
            searchBtn.setClickable(true);
            searchBtn.setOnClickListener(new OnClickListener() {
                @Override public void onClick(View v) { ModernUiHelper.triggerSearch(activity, activeTab); }
            });
            searchMotion = new ColorOsPhysics.TouchMotionController(activity, searchBtn, new Runnable() {
                @Override public void run() {
                    searchMotion.applyTo(searchBtn, 1.0f, 0.0f, 1.0f);
                    searchBtn.invalidate();
                }
            });
            searchBtn.setOnTouchListener(new OnTouchListener() {
                @Override
                public boolean onTouch(View v, MotionEvent e) {
                    if (e.getActionMasked() == MotionEvent.ACTION_DOWN && getParent() != null) {
                        getParent().requestDisallowInterceptTouchEvent(true);
                    }
                    searchMotion.onTouch(e);
                    return false; // preserve click listener
                }
            });
            addView(searchBtn, new LayoutParams(btnSz, btnSz));

            // Circular More button (stock TYPE_FRAMEWORK_TOP_BAR_BLUR + tap-only menu open + ColorOS physics)
            moreBtn = new BlurEngine.BackdropGlassFrame(activity, blurSrc, true, btnSz * 0.5f);
            moreBtn.setSurface(BlurEngine.SURFACE_TOP_BTN);
            moreBtn.setSpotlight(new BlurEngine.SurfaceSpotlightDrawable(
                    activity, true, 0.15f, 0.15f, 100.0f, 500.0f, btnSz * 0.5f));
            ImageView mIcon = new ImageView(activity);
            mIcon.setImageDrawable(new VectorIconDrawable(VectorIconDrawable.MORE, iconFg));
            moreBtn.addView(mIcon, new LayoutParams(isz, isz, Gravity.CENTER));
            GlassPopupMenu.setHeaderMoreAnchor(moreBtn);
            moreBtn.setClickable(true);
            moreBtn.setOnClickListener(new OnClickListener() {
                @Override
                public void onClick(View v) {
                    openMoreMenu();
                }
            });
            moreMotion = new ColorOsPhysics.TouchMotionController(activity, moreBtn, new Runnable() {
                @Override public void run() {
                    moreMotion.applyTo(moreBtn, 1.0f, 0.0f, 1.0f);
                    moreBtn.invalidate();
                }
            });
            final float[] moreDownPos = new float[2];
            final boolean[] moreDragged = new boolean[1];
            moreBtn.setOnTouchListener(new OnTouchListener() {
                @Override
                public boolean onTouch(View v, MotionEvent e) {
                    int a = e.getActionMasked();
                    if (a == MotionEvent.ACTION_DOWN) {
                        if (getParent() != null) getParent().requestDisallowInterceptTouchEvent(true);
                        moreDownPos[0] = e.getRawX();
                        moreDownPos[1] = e.getRawY();
                        moreDragged[0] = false;
                    } else if (a == MotionEvent.ACTION_MOVE) {
                        if (Math.hypot(e.getRawX() - moreDownPos[0], e.getRawY() - moreDownPos[1]) > touchSlop) {
                            moreDragged[0] = true;
                        }
                    }
                    moreMotion.onTouch(e);
                    if (a == MotionEvent.ACTION_UP) {
                        boolean isHold = (e.getEventTime() - e.getDownTime()) >= 400L;
                        if (moreDragged[0] || isHold) {
                            v.setPressed(false);
                            moreDragged[0] = false;
                            return true; // swallow click on hold or drag
                        }
                    } else if (a == MotionEvent.ACTION_CANCEL) {
                        v.setPressed(false);
                        moreDragged[0] = false;
                    }
                    return false; // open menu strictly on tap (onClick)
                }
            });
            addView(moreBtn, new LayoutParams(btnSz, btnSz));

            layoutHeaderControls();
        }

        private void openMoreMenu() {
            if (activeTab == UiTheme.TAB_CONTACTS) {
                GlassPopupMenu.triggerContactsMoreMenu(activity, moreBtn);
            } else {
                GlassPopupMenu.triggerCallsMoreMenu(activity, null, moreBtn);
            }
        }

        private TextView makeSegLabel(Context ctx, String text, boolean active) {
            TextView tv = new TextView(ctx);
            tv.setText(text);
            tv.setGravity(Gravity.CENTER);
            tv.setTypeface(UiTheme.font(500));
            tv.setTextSize(TypedValue.COMPLEX_UNIT_PX, UiTheme.refPx(ctx, 33.0f));
            tv.setTextColor(active ? 0xFFF4F4F4 : 0xFFD0D0D4);
            tv.setClickable(true);
            return tv;
        }

        private void layoutHeaderControls() {
            int btnTop = UiTheme.headerBtnTop(activity);
            int btnSz = UiTheme.refPx(activity, UiTheme.REF_HEADER_BTN_SIZE);
            int searchX = UiTheme.refPx(activity, UiTheme.REF_HEADER_SEARCH_CX) - btnSz / 2;
            int moreX = UiTheme.refPx(activity, UiTheme.REF_HEADER_MORE_CX) - btnSz / 2;
            int pillW = UiTheme.refPx(activity, 312.0f);
            int pillX = searchX - pillW - UiTheme.refPx(activity, 28.0f);

            LayoutParams slp = (LayoutParams) searchBtn.getLayoutParams();
            slp.leftMargin = searchX; slp.topMargin = btnTop;
            searchBtn.setLayoutParams(slp);

            LayoutParams mlp = (LayoutParams) moreBtn.getLayoutParams();
            mlp.leftMargin = moreX; mlp.topMargin = btnTop;
            moreBtn.setLayoutParams(mlp);

            LayoutParams plp = (LayoutParams) filterPill.getLayoutParams();
            plp.leftMargin = pillX; plp.topMargin = btnTop;
            filterPill.setLayoutParams(plp);

            int titleX = UiTheme.refPx(activity, 40.0f);
            LayoutParams tlp = (LayoutParams) titleTv.getLayoutParams();
            tlp.leftMargin = titleX; tlp.topMargin = btnTop + btnSz + UiTheme.refPx(activity, 22.0f);
            titleTv.setLayoutParams(tlp);

            LayoutParams clp = (LayoutParams) countTv.getLayoutParams();
            clp.leftMargin = titleX; clp.topMargin = tlp.topMargin + UiTheme.refPx(activity, 100.0f);
            countTv.setLayoutParams(clp);
        }

        private void applyThumbVisual(float p) {
            float clamped = Math.max(0.0f, Math.min(1.0f, p));
            pillProgress = clamped;
            filterThumb.setTranslationX(clamped * thumbShiftPx);
            allLabel.setTextColor(blendColor(0xFFF4F4F4, 0xFFD0D0D4, clamped));
            missedLabel.setTextColor(blendColor(0xFFD0D0D4, 0xFFF4F4F4, clamped));
        }

        private void switchCallsFilter(final boolean missed) {
            if (missedSelected == missed) return;
            missedSelected = missed;
            thumbPosSpring.tuneResponseBounce(0.40f, 0.10f);
            thumbPosSpring.to(missed ? 1.0f : 0.0f);
            // Switch real adapter data on the very next frame so pill starts sliding cleanly
            post(new Runnable() {
                @Override public void run() { CallLogController.setMissedOnly(missed); }
            });
        }

        void setTab(int tab) {
            if (activeTab == tab) return;
            activeTab = tab;
            setTranslationX(0.0f);
            titleTv.animate().cancel();
            countTv.animate().cancel();
            titleTv.setTranslationX(0.0f);
            titleTv.setTranslationY(0.0f);
            titleTv.setScaleX(1.0f);
            titleTv.setScaleY(1.0f);
            titleTv.setAlpha(1.0f);
            countTv.setTranslationX(0.0f);
            countTv.setTranslationY(0.0f);
            countTv.setAlpha(tab == UiTheme.TAB_CONTACTS ? 0.0f : 1.0f);
            if (tab == UiTheme.TAB_MESSAGES) {
                setVisibility(GONE);
                setAlpha(0.0f);
                return;
            }
            setVisibility(VISIBLE);
            setAlpha(1.0f);
            titleTv.setText(tab == UiTheme.TAB_CONTACTS ? "Contacts" : "Calls");
            countTv.setVisibility(tab == UiTheme.TAB_CONTACTS ? VISIBLE : GONE);
            filterPill.setVisibility(tab == UiTheme.TAB_CALLS ? VISIBLE : GONE);
            lastCollapse = -1.0f;
            lastTitleH = -1;
            displayP = -1.0f;
            lastFrameNs = 0L;
            if (tab == UiTheme.TAB_CONTACTS) lastCount = -1;
        }

        void setSwipeAlpha(float a) {
            if (activeTab == UiTheme.TAB_MESSAGES) return;
            float c = Math.max(0.0f, Math.min(1.0f, a));
            if (Math.abs(getAlpha() - c) >= 0.005f) setAlpha(c);
        }

        void animateTabTransition(float dir, float distPx) {
            titleTv.animate().cancel();
            titleTv.setTranslationX(dir * distPx);
            titleTv.setAlpha(1.0f);
            titleTv.animate().translationX(0.0f).setDuration(200).setInterpolator(UiTheme.TAB_IN_EASE).start();
            if (countTv.getVisibility() == VISIBLE) {
                countTv.animate().cancel();
                countTv.setTranslationX(dir * distPx);
                countTv.animate().translationX(0.0f).setDuration(200).setInterpolator(UiTheme.TAB_IN_EASE).start();
            }
        }

        float updateForScroll(int tab, float scrollPx, ViewGroup list) {
            if (tab == UiTheme.TAB_MESSAGES) return 0.0f;
            if (tab == UiTheme.TAB_CONTACTS && list != null && (countTick++ % 24 == 0 || lastCount <= 0)) {
                updateContactsCount(list);
            }
            float range = Math.max(1.0f, UiTheme.refPx(activity, 117.0f));
            float targetP = Math.max(0.0f, Math.min(1.0f, scrollPx / range));
            // Smooth OnePlus Contacts-style damped delay (stops requesting frames once settled!)
            long nowNs = System.nanoTime();
            if (displayP < 0.0f || lastFrameNs == 0L) {
                displayP = targetP;
            } else {
                float dt = Math.min(0.05f, Math.max(0.001f, (nowNs - lastFrameNs) / 1.0e9f));
                displayP += (targetP - displayP) * (1.0f - (float) Math.exp(-dt * 14.5));
                if (Math.abs(targetP - displayP) < 0.0015f) {
                    displayP = targetP;
                } else {
                    postInvalidateOnAnimation();
                }
            }
            lastFrameNs = nowNs;
            float p = displayP;
            int titleH = titleTv.getHeight();
            if (tab == UiTheme.TAB_CONTACTS && countTv.getVisibility() == VISIBLE) {
                float listTy = list != null ? list.getTranslationY() : 0.0f;
                float effScroll = Math.max(0.0f, scrollPx + Math.max(0.0f, -listTy));
                float fadeDist = Math.max(1.0f, UiTheme.refPx(activity, 28.0f));
                float countAlpha = Math.max(0.0f, 1.0f - (effScroll / fadeDist));
                // Also clamp strictly against the live top edge of the first visible row ("#")
                // so countTv is guaranteed invisible before "#" can ever reach it.
                if (list != null && countTv.getHeight() > 0 && countAlpha > 0.0f) {
                    int[] cLoc = new int[2];
                    countTv.getLocationOnScreen(cLoc);
                    float countRestBot = cLoc[1] - countTv.getTranslationY() + countTv.getHeight();
                    int cnt = Math.min(list.getChildCount(), 4);
                    int[] lLoc = new int[2];
                    for (int i = 0; i < cnt; i++) {
                        View c = list.getChildAt(i);
                        if (c == null || c.getVisibility() != VISIBLE || c.getHeight() <= 0) continue;
                        c.getLocationOnScreen(lLoc);
                        float gap = lLoc[1] - countRestBot;
                        float safeGap = UiTheme.refPx(activity, 26.0f);
                        float ramp = Math.max(1.0f, UiTheme.refPx(activity, 34.0f));
                        float gapAlpha = Math.max(0.0f, Math.min(1.0f, (gap - safeGap) / ramp));
                        if (gapAlpha < countAlpha) countAlpha = gapAlpha;
                        break;
                    }
                }
                countTv.setAlpha(countAlpha);
                countTv.setTranslationY((-UiTheme.refPx(activity, 12.0f)) * (1.0f - countAlpha));
            }
            if (Math.abs(p - lastCollapse) >= 0.0005f || titleH != lastTitleH) {
                lastCollapse = p;
                lastTitleH = titleH;
                float scale = 1.0f - (0.28f * p);
                float btnCenterY = UiTheme.headerBtnTop(activity) + UiTheme.refPx(activity, UiTheme.REF_HEADER_BTN_SIZE) * 0.5f;
                float startTop = UiTheme.headerBtnTop(activity) + UiTheme.refPx(activity, UiTheme.REF_HEADER_BTN_SIZE) + UiTheme.refPx(activity, 22.0f);
                float h = titleH > 0 ? titleH : UiTheme.refPx(activity, 76.0f);
                float startCenterY = startTop + h * 0.5f;
                float ty = (btnCenterY - startCenterY) * p;
                titleTv.setPivotX(0.0f);
                titleTv.setPivotY(h * 0.5f);
                titleTv.setScaleX(scale);
                titleTv.setScaleY(scale);
                titleTv.setTranslationY(ty);
            }
            return p;
        }

        private void updateContactsCount(ViewGroup list) {
            try {
                Object adapter = list.getClass().getMethod("getAdapter").invoke(list);
                if (adapter != null) {
                    int cnt = (Integer) adapter.getClass().getMethod("getItemCount").invoke(adapter);
                    if (cnt != lastCount && cnt > 0) {
                        lastCount = cnt;
                        countTv.setText(cnt + " contacts");
                        BlurEngine.markDirty(true);
                    }
                }
            } catch (Throwable ignored) {}
        }

        void invalidateGlass() {
            filterPill.invalidate();
            searchBtn.invalidate();
            moreBtn.invalidate();
        }
    }

    static final class DockActiveCapsuleView extends View {
        private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint strokePaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private int activeTab = -1;
        private float pos;
        private ValueAnimator anim;

        DockActiveCapsuleView(Context ctx) {
            super(ctx);
            boolean dark = UiTheme.isDark(ctx);
            paint.setColor(dark ? 0x20FFFFFF : 0x18000000);
            strokePaint.setStyle(Paint.Style.STROKE);
            strokePaint.setStrokeWidth(Math.max(1.0f, ctx.getResources().getDisplayMetrics().density * 0.6f));
            strokePaint.setColor(dark ? 0x10FFFFFF : 0x12000000);
        }

        void setActiveTab(int tab, boolean animate) {
            if (activeTab == tab && Math.abs(pos - tab) < 0.001f) return;
            activeTab = tab;
            float target = Math.max(0, Math.min(2, tab));
            if (anim != null) anim.cancel();
            if (!animate || getWidth() <= 0) {
                pos = target;
                invalidate();
                return;
            }
            anim = ValueAnimator.ofFloat(pos, target);
            anim.setDuration(240);
            anim.setInterpolator(UiTheme.EASE_OUT);
            anim.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
                @Override
                public void onAnimationUpdate(ValueAnimator a) {
                    pos = (Float) a.getAnimatedValue();
                    invalidate();
                }
            });
            anim.start();
        }

        @Override
        protected void onDraw(Canvas canvas) {
            int w = getWidth();
            int h = getHeight();
            if (w <= 0 || h <= 0) return;
            float pad = UiTheme.dp(getContext(), 4);
            float cellW = (w - pad * 2) / 3.0f;
            float left = pad + pos * cellW;
            float r = (h - pad * 2) * 0.5f;
            canvas.drawRoundRect(left, pad, left + cellW, h - pad, r, r, paint);
            float half = strokePaint.getStrokeWidth() * 0.5f;
            canvas.drawRoundRect(left + half, pad + half, left + cellW - half, h - pad - half, Math.max(0, r - half), Math.max(0, r - half), strokePaint);
        }
    }

    static final class NativeRowDividerDrawable extends Drawable {
        private final int leftPx;
        private final int rightMarginPx;
        private final Paint paint = new Paint();

        NativeRowDividerDrawable(int leftPx, int rightMarginPx, int color) {
            this.leftPx = leftPx;
            this.rightMarginPx = rightMarginPx;
            this.paint.setColor(color);
            this.paint.setStrokeWidth(1.0f);
        }

        @Override
        public void draw(Canvas canvas) {
            Rect b = getBounds();
            float y = b.bottom - 0.5f;
            canvas.drawLine(b.left + leftPx, y, b.right - rightMarginPx, y, paint);
        }

        @Override public void setAlpha(int a) { paint.setAlpha(a); }
        @Override public void setColorFilter(ColorFilter cf) { paint.setColorFilter(cf); }
        @Override public int getOpacity() { return PixelFormat.TRANSLUCENT; }
    }

    static final class DockTabIconDrawable extends Drawable {
        private final int tab;
        private final boolean filled;
        private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint cutPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Path path = new Path();

        DockTabIconDrawable(int tab, boolean filled, int color) {
            this.tab = tab;
            this.filled = filled;
            paint.setColor(color);
            paint.setStyle(filled ? Paint.Style.FILL : Paint.Style.STROKE);
            paint.setStrokeWidth(1.9f);
            paint.setStrokeCap(Paint.Cap.ROUND);
            paint.setStrokeJoin(Paint.Join.ROUND);
            cutPaint.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.CLEAR));
        }

        @Override
        public void draw(Canvas canvas) {
            Rect b = getBounds();
            if (b.isEmpty()) return;
            canvas.save();
            canvas.translate(b.left, b.top);
            canvas.scale(b.width() / 24.0f, b.height() / 24.0f);
            path.reset();
            if (tab == UiTheme.TAB_CALLS) {
                path.moveTo(6.6f, 10.8f);
                path.cubicTo(8.0f, 13.6f, 10.4f, 16.0f, 13.2f, 17.4f);
                path.lineTo(15.4f, 15.2f);
                path.cubicTo(15.7f, 14.9f, 16.1f, 14.8f, 16.5f, 14.9f);
                path.cubicTo(17.6f, 15.3f, 18.8f, 15.5f, 20.0f, 15.5f);
                path.cubicTo(20.6f, 15.5f, 21.0f, 15.9f, 21.0f, 16.5f);
                path.lineTo(21.0f, 20.0f);
                path.cubicTo(21.0f, 20.6f, 20.6f, 21.0f, 20.0f, 21.0f);
                path.cubicTo(10.6f, 21.0f, 3.0f, 13.4f, 3.0f, 4.0f);
                path.cubicTo(3.0f, 3.4f, 3.4f, 3.0f, 4.0f, 3.0f);
                path.lineTo(7.5f, 3.0f);
                path.cubicTo(8.1f, 3.0f, 8.5f, 3.4f, 8.5f, 4.0f);
                path.cubicTo(8.5f, 5.2f, 8.7f, 6.4f, 9.1f, 7.5f);
                path.cubicTo(9.2f, 7.9f, 9.1f, 8.3f, 8.8f, 8.6f);
                path.close();
                canvas.drawPath(path, paint);
            } else if (tab == UiTheme.TAB_MESSAGES) {
                path.moveTo(12.0f, 3.0f);
                path.cubicTo(6.75f, 3.0f, 2.5f, 6.82f, 2.5f, 11.55f);
                path.cubicTo(2.5f, 13.65f, 3.35f, 15.58f, 4.78f, 17.07f);
                path.lineTo(3.6f, 20.6f);
                path.lineTo(7.95f, 19.3f);
                path.cubicTo(9.35f, 19.84f, 10.64f, 20.1f, 12.0f, 20.1f);
                path.cubicTo(17.25f, 20.1f, 21.5f, 16.28f, 21.5f, 11.55f);
                path.cubicTo(21.5f, 6.82f, 17.25f, 3.0f, 12.0f, 3.0f);
                path.close();
                if (filled) {
                    int s = canvas.saveLayer(0, 0, 24, 24, null);
                    canvas.drawPath(path, paint);
                    canvas.drawCircle(7.8f, 11.55f, 1.35f, cutPaint);
                    canvas.drawCircle(12.0f, 11.55f, 1.35f, cutPaint);
                    canvas.drawCircle(16.2f, 11.55f, 1.35f, cutPaint);
                    canvas.restoreToCount(s);
                } else {
                    canvas.drawPath(path, paint);
                    Paint dot = new Paint(Paint.ANTI_ALIAS_FLAG);
                    dot.setColor(paint.getColor());
                    canvas.drawCircle(7.8f, 11.55f, 1.15f, dot);
                    canvas.drawCircle(12.0f, 11.55f, 1.15f, dot);
                    canvas.drawCircle(16.2f, 11.55f, 1.15f, dot);
                }
            } else {
                canvas.drawCircle(12.0f, 8.0f, 3.8f, paint);
                path.moveTo(5.0f, 20.0f);
                path.cubicTo(5.0f, 15.8f, 8.2f, 13.5f, 12.0f, 13.5f);
                path.cubicTo(15.8f, 13.5f, 19.0f, 15.8f, 19.0f, 20.0f);
                if (filled) path.close();
                canvas.drawPath(path, paint);
            }
            canvas.restore();
        }

        @Override public void setAlpha(int a) { paint.setAlpha(a); }
        @Override public void setColorFilter(ColorFilter cf) { paint.setColorFilter(cf); }
        @Override public int getOpacity() { return PixelFormat.TRANSLUCENT; }
    }

    static final class CallArrowDrawable extends Drawable {
        static final int INCOMING = 0;      // ↘
        static final int OUTGOING = 1;      // ↖
        static final int MISSED = 2;        // ↘ red
        static final int INCOMING_WIFI = 3; // WiFi + ↓
        static final int OUTGOING_WIFI = 4; // WiFi + ↑
        static final int MISSED_WIFI = 5;   // WiFi + ↓ red

        private final int kind;
        private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint fillPaint = new Paint(Paint.ANTI_ALIAS_FLAG);

        CallArrowDrawable(int kind, int color) {
            this.kind = kind;
            paint.setColor(color);
            paint.setStyle(Paint.Style.STROKE);
            paint.setStrokeWidth(3.6f);
            paint.setStrokeCap(Paint.Cap.ROUND);
            paint.setStrokeJoin(Paint.Join.ROUND);
            fillPaint.setColor(color);
            fillPaint.setStyle(Paint.Style.FILL);
        }

        @Override
        public void draw(Canvas canvas) {
            Rect b = getBounds();
            if (b.isEmpty()) return;
            canvas.save();
            canvas.translate(b.left, b.top);
            if (kind == INCOMING_WIFI || kind == OUTGOING_WIFI || kind == MISSED_WIFI) {
                canvas.scale(b.width() / 35.0f, b.height() / 27.0f);
                paint.setStrokeWidth(3.7f);
                canvas.drawArc(-5.5f, 4.0f, 31.5f, 41.0f, -132.0f, 84.0f, false, paint);
                canvas.drawArc(1.5f, 11.0f, 24.5f, 34.0f, -132.0f, 84.0f, false, paint);
                canvas.drawCircle(13.0f, 20.5f, 3.0f, fillPaint);
                paint.setStrokeWidth(2.7f);
                if (kind == OUTGOING_WIFI) {
                    canvas.drawLine(29.2f, 24.2f, 29.2f, 13.8f, paint);
                    canvas.drawLine(25.6f, 17.5f, 29.2f, 13.8f, paint);
                    canvas.drawLine(32.8f, 17.5f, 29.2f, 13.8f, paint);
                } else {
                    canvas.drawLine(29.2f, 13.8f, 29.2f, 24.2f, paint);
                    canvas.drawLine(25.6f, 20.5f, 29.2f, 24.2f, paint);
                    canvas.drawLine(32.8f, 20.5f, 29.2f, 24.2f, paint);
                }
                paint.setStrokeWidth(3.6f);
            } else {
                canvas.scale(b.width() / 24.0f, b.height() / 24.0f);
                if (kind == OUTGOING) {
                    canvas.drawLine(20.4f, 20.4f, 3.8f, 3.8f, paint);
                    canvas.drawLine(15.2f, 3.5f, 3.5f, 3.5f, paint);
                    canvas.drawLine(3.5f, 15.2f, 3.5f, 3.5f, paint);
                } else {
                    // INCOMING & MISSED match OnePlus Phone bold ↘ arrow (23x23 refPx)
                    canvas.drawLine(3.5f, 3.5f, 20.2f, 20.2f, paint);
                    canvas.drawLine(8.8f, 20.5f, 20.5f, 20.5f, paint);
                    canvas.drawLine(20.5f, 8.8f, 20.5f, 20.5f, paint);
                }
            }
            canvas.restore();
        }

        @Override public void setAlpha(int a) { paint.setAlpha(a); fillPaint.setAlpha(a); }
        @Override public void setColorFilter(ColorFilter cf) { paint.setColorFilter(cf); fillPaint.setColorFilter(cf); }
        @Override public int getOpacity() { return PixelFormat.TRANSLUCENT; }
    }

    static final class VoBadgeDrawable extends Drawable {
        private final String top;
        private final String bottom;
        private final float topSizePx;
        private final float botSizePx;
        private final int wPx;
        private final int hPx;
        private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);

        VoBadgeDrawable(Context ctx, String top, String bottom, int color) {
            this.top = top;
            this.bottom = bottom;
            boolean isWifi = "WiFi".equals(bottom);
            this.topSizePx = UiTheme.refPx(ctx, 18.5f);
            this.botSizePx = UiTheme.refPx(ctx, isWifi ? 16.5f : 18.5f);
            this.hPx = UiTheme.refPx(ctx, 31.0f);
            paint.setColor(color);
            paint.setTextAlign(Paint.Align.CENTER);
            paint.setTypeface(UiTheme.font(700));
            paint.setTextScaleX(isWifi ? 0.95f : 1.0f);
            paint.setTextSize(topSizePx);
            float tw = paint.measureText(top);
            paint.setTextSize(botSizePx);
            float bw = paint.measureText(bottom);
            this.wPx = Math.max(UiTheme.refPx(ctx, isWifi ? 36.0f : 27.0f), (int) Math.ceil(Math.max(tw, bw)) + 2);
        }

        @Override public int getIntrinsicWidth() { return wPx; }
        @Override public int getIntrinsicHeight() { return hPx; }

        @Override
        public void draw(Canvas canvas) {
            Rect b = getBounds();
            float cx = b.centerX();
            paint.setTextSize(topSizePx);
            canvas.drawText(top, cx, b.top + UiTheme.refPx(null, 14.0f), paint);
            paint.setTextSize(botSizePx);
            canvas.drawText(bottom, cx, b.bottom - UiTheme.refPx(null, 0.5f), paint);
        }

        @Override public void setAlpha(int a) { paint.setAlpha(a); }
        @Override public void setColorFilter(ColorFilter cf) { paint.setColorFilter(cf); }
        @Override public int getOpacity() { return PixelFormat.TRANSLUCENT; }
    }

    static final class HdPillDrawable extends Drawable {
        private final int wPx;
        private final int hPx;
        private final float radiusPx;
        private final Paint bg = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint text = new Paint(Paint.ANTI_ALIAS_FLAG);

        HdPillDrawable(Context ctx, int fillColor, int textColor) {
            this.wPx = UiTheme.refPx(ctx, 37.0f);
            this.hPx = UiTheme.refPx(ctx, 27.0f);
            this.radiusPx = UiTheme.refPx(ctx, 4.5f);
            bg.setColor(fillColor);
            text.setColor(textColor);
            text.setTextAlign(Paint.Align.CENTER);
            text.setTypeface(UiTheme.font(700));
            text.setTextSize(UiTheme.refPx(ctx, 19.5f));
        }

        @Override public int getIntrinsicWidth() { return wPx; }
        @Override public int getIntrinsicHeight() { return hPx; }

        @Override
        public void draw(Canvas canvas) {
            Rect b = getBounds();
            canvas.drawRoundRect(b.left, b.top, b.right, b.bottom, radiusPx, radiusPx, bg);
            float base = b.centerY() - (text.descent() + text.ascent()) * 0.5f;
            canvas.drawText("HD", b.centerX(), base, text);
        }

        @Override public void setAlpha(int a) { bg.setAlpha(a); text.setAlpha(a); }
        @Override public void setColorFilter(ColorFilter cf) { bg.setColorFilter(cf); text.setColorFilter(cf); }
        @Override public int getOpacity() { return PixelFormat.TRANSLUCENT; }
    }

    static final class InfoCircleDrawable extends Drawable {
        private final int sizePx;
        private final Paint stroke = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint fill = new Paint(Paint.ANTI_ALIAS_FLAG);

        InfoCircleDrawable(Context ctx, int color) {
            this.sizePx = UiTheme.refPx(ctx, 46.0f);
            stroke.setColor(color);
            stroke.setStyle(Paint.Style.STROKE);
            stroke.setStrokeCap(Paint.Cap.ROUND);
            fill.setColor(color);
            fill.setStyle(Paint.Style.FILL);
        }

        @Override public int getIntrinsicWidth() { return sizePx; }
        @Override public int getIntrinsicHeight() { return sizePx; }

        @Override
        public void draw(Canvas canvas) {
            Rect b = getBounds();
            if (b.isEmpty()) return;
            float sz = Math.min(b.width(), b.height());
            float cx = b.centerX();
            float cy = b.centerY();
            float u = sz / 46.0f;
            // OnePlus Phone reference: 46 refPx diameter, ~2.7 refPx hairline stroke
            stroke.setStrokeWidth(2.65f * u);
            canvas.drawCircle(cx, cy, 21.3f * u, stroke);
            canvas.drawCircle(cx, cy - 10.2f * u, 1.65f * u, fill);
            canvas.drawLine(cx, cy - 3.6f * u, cx, cy + 9.8f * u, stroke);
        }

        @Override public void setAlpha(int a) { stroke.setAlpha(a); fill.setAlpha(a); }
        @Override public void setColorFilter(ColorFilter cf) { stroke.setColorFilter(cf); fill.setColorFilter(cf); }
        @Override public int getOpacity() { return PixelFormat.TRANSLUCENT; }
    }

    static final class VectorIconDrawable extends Drawable {
        static final int SEARCH = 0;
        static final int MORE = 1;
        private final int kind;
        private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);

        VectorIconDrawable(int kind, int color) {
            this.kind = kind;
            paint.setColor(color);
            paint.setStrokeCap(Paint.Cap.ROUND);
        }

        @Override
        public void draw(Canvas canvas) {
            Rect b = getBounds();
            if (b.isEmpty()) return;
            canvas.save();
            canvas.translate(b.left, b.top);
            canvas.scale(b.width() / 24.0f, b.height() / 24.0f);
            if (kind == SEARCH) {
                paint.setStyle(Paint.Style.STROKE);
                paint.setStrokeWidth(2.1f);
                canvas.drawCircle(10.5f, 10.5f, 6.2f, paint);
                canvas.drawLine(15.2f, 15.2f, 20.0f, 20.0f, paint);
            } else {
                paint.setStyle(Paint.Style.FILL);
                canvas.drawCircle(12.0f, 6.0f, 1.75f, paint);
                canvas.drawCircle(12.0f, 12.0f, 1.75f, paint);
                canvas.drawCircle(12.0f, 18.0f, 1.75f, paint);
            }
            canvas.restore();
        }

        @Override public void setAlpha(int a) { paint.setAlpha(a); }
        @Override public void setColorFilter(ColorFilter cf) { paint.setColorFilter(cf); }
        @Override public int getOpacity() { return PixelFormat.TRANSLUCENT; }
    }

    static final class ProfileCircleDrawable extends Drawable {
        private final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);

        ProfileCircleDrawable(int color) {
            p.setColor(color);
            p.setStyle(Paint.Style.STROKE);
            p.setStrokeWidth(1.8f);
        }

        @Override
        public void draw(Canvas c) {
            Rect b = getBounds();
            c.save();
            c.translate(b.left, b.top);
            c.scale(b.width() / 24.0f, b.height() / 24.0f);
            c.drawCircle(12, 12, 9, p);
            c.drawCircle(12, 9.5f, 3.0f, p);
            c.drawArc(6.8f, 14.0f, 17.2f, 23.0f, 195, 150, false, p);
            c.restore();
        }

        @Override public void setAlpha(int a) { p.setAlpha(a); }
        @Override public void setColorFilter(ColorFilter cf) { p.setColorFilter(cf); }
        @Override public int getOpacity() { return PixelFormat.TRANSLUCENT; }
    }

    static final class DockBadgeView extends View {
        private final Paint bg = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint text = new Paint(Paint.ANTI_ALIAS_FLAG);
        private int count;

        DockBadgeView(Context ctx) {
            super(ctx);
            bg.setColor(0xFF1A82FF);
            text.setColor(0xFFFFFFFF);
            text.setTextAlign(Paint.Align.CENTER);
            text.setTypeface(UiTheme.font(600));
            text.setTextSize(UiTheme.refPx(ctx, 22.0f));
            setVisibility(GONE);
        }

        void setCount(int n) {
            if (count == n) return;
            count = n;
            setVisibility(n > 0 ? VISIBLE : GONE);
            invalidate();
        }

        @Override
        protected void onDraw(Canvas canvas) {
            if (count <= 0) return;
            int w = getWidth();
            int h = getHeight();
            if (w <= 0 || h <= 0) return;
            float r = h * 0.5f;
            canvas.drawRoundRect(0, 0, w, h, r, r, bg);
            String label = count > 99 ? "99+" : String.valueOf(count);
            float base = h * 0.5f - (text.descent() + text.ascent()) * 0.5f;
            canvas.drawText(label, w * 0.5f, base, text);
        }
    }

    static final class AzIndexView extends View {
        private static final String[] LETTERS = {
            "★", "#", "A", "B", "C", "D", "E", "F", "G", "H", "I", "J", "K", "L",
            "M", "N", "O", "P", "Q", "R", "S", "T", "U", "V", "W", "X", "Y", "Z"
        };
        private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private int lastIdx = -1;

        AzIndexView(Context ctx) {
            super(ctx);
            paint.setColor(0xFF8F96A2);
            paint.setTextAlign(Paint.Align.CENTER);
            paint.setTypeface(UiTheme.font(500));
            paint.setTextSize(UiTheme.refPx(ctx, 21.0f));
        }

        @Override
        protected void onDraw(Canvas canvas) {
            int w = getWidth();
            int h = getHeight();
            if (w <= 0 || h <= 0) return;
            float step = (float) h / LETTERS.length;
            float cx = w * 0.5f;
            float baseOff = (paint.descent() + paint.ascent()) * 0.5f;
            for (int i = 0; i < LETTERS.length; i++) {
                float cy = step * (i + 0.5f) - baseOff;
                canvas.drawText(LETTERS[i], cx, cy, paint);
            }
        }

        @Override
        public boolean onTouchEvent(MotionEvent ev) {
            int act = ev.getActionMasked();
            if (act == MotionEvent.ACTION_DOWN || act == MotionEvent.ACTION_MOVE) {
                int h = Math.max(1, getHeight());
                int idx = Math.max(0, Math.min(LETTERS.length - 1, (int) ((ev.getY() / h) * LETTERS.length)));
                if (idx != lastIdx) {
                    lastIdx = idx;
                    jumpToLetter(LETTERS[idx]);
                }
                return true;
            }
            if (act == MotionEvent.ACTION_UP || act == MotionEvent.ACTION_CANCEL) {
                lastIdx = -1;
                return true;
            }
            return super.onTouchEvent(ev);
        }

        private void jumpToLetter(String letter) {
            ViewGroup rv = ModernUiHelper.getContactsList();
            if (rv == null) return;
            try {
                Object adapter = rv.getClass().getMethod("getAdapter").invoke(rv);
                if (adapter == null) return;
                int count = (Integer) adapter.getClass().getMethod("getItemCount").invoke(adapter);
                if (count <= 0) return;
                int target;
                if ("★".equals(letter) || "#".equals(letter)) {
                    target = 0;
                } else {
                    int li = Math.max(0, letter.charAt(0) - 'A');
                    target = Math.min(count - 1, Math.round((li / 25.0f) * (count - 1)));
                }
                rv.getClass().getMethod("scrollToPosition", int.class).invoke(rv, target);
                BlurEngine.markDirty(false);
            } catch (Throwable ignored) {}
        }
    }

    private static int blendColor(int a, int b, float t) {
        float inv = 1.0f - t;
        int cr = Math.round(Color.red(a) * inv + Color.red(b) * t);
        int cg = Math.round(Color.green(a) * inv + Color.green(b) * t);
        int cb = Math.round(Color.blue(a) * inv + Color.blue(b) * t);
        return Color.argb(255, cr, cg, cb);
    }
}
