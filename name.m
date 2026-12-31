#import <UIKit/UIKit.h>

__attribute__((constructor))
static void showName(void) {
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, 2 * NSEC_PER_SEC),
                   dispatch_get_main_queue(), ^{
        UIWindow *window = nil;
        for (UIScene *s in UIApplication.sharedApplication.connectedScenes) {
            if (![s isKindOfClass:UIWindowScene.class]) continue;
            for (UIWindow *w in ((UIWindowScene *)s).windows)
                if (w.isKeyWindow) window = w;
        }
        UIAlertController *a = [UIAlertController
            alertControllerWithTitle:@"HAMA VIP"
            message:@"بەخێربێیت"
            preferredStyle:UIAlertControllerStyleAlert];
        [a addAction:[UIAlertAction actionWithTitle:@"باشە"
            style:UIAlertActionStyleDefault handler:nil]];
        [window.rootViewController presentViewController:a
            animated:YES completion:nil];
    });
}
