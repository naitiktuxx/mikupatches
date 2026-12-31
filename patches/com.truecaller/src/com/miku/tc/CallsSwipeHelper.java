package com.miku.tc;

import android.app.Activity;

/**
 * Clean façade preserved for calls_swipe_tabs.py.
 * Delegates to the single unified GestureController Window.Callback so
 * horizontal dock-tab swipe and vertical rubber-band overscroll never fight
 * or double-wrap.
 */
public final class CallsSwipeHelper {
    private CallsSwipeHelper() {}

    public static void install(Activity activity) {
        GestureController.install(activity);
    }
}
