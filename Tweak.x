#import <UIKit/UIKit.h>
#import <CallKit/CallKit.h>

@interface PHAudioCallViewController : UIViewController
@end

static NSString *cleanPhoneNumber(NSString *raw) {
    if (!raw) return nil;
    NSString *digits = [[raw componentsSeparatedByCharactersInSet:[[NSCharacterSet decimalDigitCharacterSet] invertedSet]] componentsJoinedByString:@""];
    if (digits.length >= 7) {
        return [digits substringFromIndex:digits.length - 7];
    }
    return digits;
}

static UIImage *imageForNumber(NSString *number) {
    NSString *folder = @"/var/mobile/Media/CallBG";
    NSString *clean = cleanPhoneNumber(number);
    
    if (clean.length > 0) {
        NSString *path = [NSString stringWithFormat:@"%@/%@.jpg", folder, clean];
        if ([[NSFileManager defaultManager] fileExistsAtPath:path]) {
            return [UIImage imageWithContentsOfFile:path];
        }
    }
    
    NSString *defaultPath = [NSString stringWithFormat:@"%@/default.jpg", folder];
    if ([[NSFileManager defaultManager] fileExistsAtPath:defaultPath]) {
        return [UIImage imageWithContentsOfFile:defaultPath];
    }
    return nil;
}

static void hideBlurViews(UIView *view) {
    for (UIView *sub in view.subviews) {
        if ([sub isKindOfClass:[UIVisualEffectView class]]) {
            sub.hidden = YES;
        }
        hideBlurViews(sub);
    }
}

%hook PHAudioCallViewController

- (void)viewWillAppear:(BOOL)animated {
    %orig;
    
    CXCallObserver *observer = [[CXCallObserver alloc] init];
    NSString *callerID = nil;
    for (CXCall *call in observer.calls) {
        if (!call.hasEnded) {
            if ([self respondsToSelector:@selector(call)]) {
                id tuCall = [self performSelector:@selector(call)];
                if ([tuCall respondsToSelector:@selector(handle)]) {
                    id handle = [tuCall performSelector:@selector(handle)];
                    if ([handle respondsToSelector:@selector(value)]) {
                        callerID = [handle performSelector:@selector(value)];
                    }
                }
            }
            break;
        }
    }

    UIImage *bgImage = imageForNumber(callerID);
    if (bgImage && ![self.view viewWithTag:998877]) {
        hideBlurViews(self.view);
        
        UIImageView *bgView = [[UIImageView alloc] initWithFrame:self.view.bounds];
        bgView.image = bgImage;
        bgView.contentMode = UIViewContentModeScaleAspectFill;
        bgView.clipsToBounds = YES;
        bgView.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
        bgView.tag = 998877;
        
        UIView *dimView = [[UIView alloc] initWithFrame:bgView.bounds];
        dimView.backgroundColor = [[UIColor blackColor] colorWithAlphaComponent:0.2];
        dimView.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
        [bgView addSubview:dimView];
        
        [self.view insertSubview:bgView atIndex:0];
        self.view.backgroundColor = [UIColor blackColor];
    }
}

%end
