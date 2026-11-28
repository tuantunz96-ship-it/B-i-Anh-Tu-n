static void showTuanModPopupIfNeeded(void) {
    static BOOL shown = NO;
    if (shown) return;

    UIWindow *targetWindow = nil;
    for (UIWindow *w in [UIApplication sharedApplication].windows) {
        if (w.isKeyWindow && w.bounds.size.width > 0) {
            targetWindow = w;
            break;
        }
    }
    if (!targetWindow) {
        targetWindow = [UIApplication sharedApplication].keyWindow;
    }
    if (!targetWindow && [UIApplication sharedApplication].windows.count > 0) {
        targetWindow = [UIApplication sharedApplication].windows.firstObject;
    }
    if (!targetWindow || targetWindow.bounds.size.width <= 0) return;

    shown = YES;
    TuanModPopupView *popup = [[TuanModPopupView alloc] initWithFrame:targetWindow.bounds];
    [targetWindow addSubview:popup];
}
