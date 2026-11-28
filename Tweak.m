#import <UIKit/UIKit.h>
#import <QuartzCore/QuartzCore.h>

@interface TuanModPopupView : UIView
@end

@implementation TuanModPopupView

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        self.backgroundColor = [[UIColor blackColor] colorWithAlphaComponent:0.45];
        self.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
        [self setupUI];
    }
    return self;
}

- (void)setupUI {
    CGFloat cardW = MIN(self.bounds.size.width * 0.68, 560.0);
    CGFloat cardH = MIN(self.bounds.size.height * 0.56, 260.0);

    UIView *card = [[UIView alloc] initWithFrame:CGRectMake(0, 0, cardW, cardH)];
    card.center = CGPointMake(CGRectGetMidX(self.bounds), CGRectGetMidY(self.bounds));
    card.autoresizingMask = UIViewAutoresizingFlexibleLeftMargin | UIViewAutoresizingFlexibleRightMargin |
                            UIViewAutoresizingFlexibleTopMargin | UIViewAutoresizingFlexibleBottomMargin;
    card.clipsToBounds = YES;
    card.layer.borderWidth = 1.5;
    card.layer.borderColor = [UIColor colorWithRed:1.0 green:0.84 blue:0.35 alpha:0.95].CGColor;
    [self addSubview:card];

    CAGradientLayer *bgGrad = [CAGradientLayer layer];
    bgGrad.frame = card.bounds;
    bgGrad.colors = @[
        (id)[UIColor colorWithRed:0.11 green:0.10 blue:0.48 alpha:0.98].CGColor,
        (id)[UIColor colorWithRed:0.22 green:0.13 blue:0.62 alpha:0.98].CGColor,
        (id)[UIColor colorWithRed:0.09 green:0.08 blue:0.40 alpha:0.98].CGColor
    ];
    bgGrad.startPoint = CGPointMake(0.0, 0.0);
    bgGrad.endPoint = CGPointMake(1.0, 1.0);
    [card.layer insertSublayer:bgGrad atIndex:0];

    CGFloat headerH = 52.0;
    UIView *header = [[UIView alloc] initWithFrame:CGRectMake(0, 0, cardW, headerH)];
    header.backgroundColor = [UIColor colorWithRed:0.07 green:0.11 blue:0.44 alpha:0.95];
    [card addSubview:header];

    UIView *goldLine = [[UIView alloc] initWithFrame:CGRectMake(0, headerH - 1.5, cardW, 1.5)];
    goldLine.backgroundColor = [UIColor colorWithRed:1.0 green:0.80 blue:0.30 alpha:0.9];
    [header addSubview:goldLine];

    UILabel *iconLabel = [[UILabel alloc] initWithFrame:CGRectMake(18, 6, 26, headerH - 12)];
    iconLabel.text = @"❖";
    iconLabel.textAlignment = NSTextAlignmentCenter;
    iconLabel.font = [UIFont systemFontOfSize:22 weight:UIFontWeightBold];
    iconLabel.textColor = [UIColor colorWithRed:1.0 green:0.82 blue:0.24 alpha:1.0];
    [header addSubview:iconLabel];

    UILabel *headerTitle = [[UILabel alloc] initWithFrame:CGRectMake(48, 6, cardW - 104, headerH - 12)];
    headerTitle.text = @"TUẤN MOD AOV";
    headerTitle.font = [UIFont italicSystemFontOfSize:19 weight:UIFontWeightBlack];
    headerTitle.textColor = [UIColor colorWithRed:1.0 green:0.84 blue:0.22 alpha:1.0];
    [header addSubview:headerTitle];

    UIButton *closeBtn = [UIButton buttonWithType:UIButtonTypeCustom];
    closeBtn.frame = CGRectMake(cardW - 48, 5, 42, 42);
    [closeBtn setTitle:@"✕" forState:UIControlStateNormal];
    [closeBtn setTitleColor:[UIColor colorWithRed:1.0 green:0.84 blue:0.26 alpha:1.0] forState:UIControlStateNormal];
    closeBtn.titleLabel.font = [UIFont systemFontOfSize:22 weight:UIFontWeightBold];
    [closeBtn addTarget:self action:@selector(closePopup) forControlEvents:UIControlEventTouchUpInside];
    [header addSubview:closeBtn];

    CGFloat bodyY = headerH;
    CGFloat bodyH = cardH - headerH;
    UILabel *mainLabel = [[UILabel alloc] initWithFrame:CGRectMake(24, bodyY, cardW - 48, bodyH)];
    mainLabel.textAlignment = NSTextAlignmentCenter;
    mainLabel.adjustsFontSizeToFitWidth = YES;
    mainLabel.minimumScaleFactor = 0.75;

    NSMutableAttributedString *attr = [[NSMutableAttributedString alloc]
        initWithString:@"Mod được tạo bởi youtuber "
            attributes:@{
                NSFontAttributeName: [UIFont systemFontOfSize:18 weight:UIFontWeightMedium],
                NSForegroundColorAttributeName: [UIColor whiteColor]
            }];
    [attr appendAttributedString:[[NSAttributedString alloc]
        initWithString:@"TUẤN MOD AOV"
            attributes:@{
                NSFontAttributeName: [UIFont systemFontOfSize:19 weight:UIFontWeightHeavy],
                NSForegroundColorAttributeName: [UIColor colorWithRed:1.0 green:0.86 blue:0.10 alpha:1.0]
            }]];
    mainLabel.attributedText = attr;
    [card addSubview:mainLabel];
}

- (void)closePopup {
    [UIView animateWithDuration:0.18 animations:^{
        self.alpha = 0.0;
    } completion:^(BOOL finished) {
        [self removeFromSuperview];
    }];
}

@end

static void showTuanModPopupIfNeeded(void) {
    static BOOL shown = NO;
    if (shown) return;

    UIWindow *targetWindow = nil;
    if (@available(iOS 13.0, *)) {
        for (UIScene *scene in [UIApplication sharedApplication].connectedScenes) {
            if ([scene isKindOfClass:[UIWindowScene class]]) {
                UIWindowScene *winScene = (UIWindowScene *)scene;
                for (UIWindow *w in winScene.windows) {
                    if (w.isKeyWindow && w.bounds.size.width > 0) {
                        targetWindow = w;
                        break;
                    }
                }
                if (!targetWindow && winScene.windows.count > 0) {
                    targetWindow = winScene.windows.firstObject;
                }
                if (targetWindow) break;
            }
        }
    }
    if (!targetWindow) {
        targetWindow = [UIApplication sharedApplication].keyWindow;
    }
    if (!targetWindow || targetWindow.bounds.size.width <= 0) return;

    shown = YES;
    TuanModPopupView *popup = [[TuanModPopupView alloc] initWithFrame:targetWindow.bounds];
    [targetWindow addSubview:popup];
}

__attribute__((constructor))
static void TuanModInit(void) {
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(4.0 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        showTuanModPopupIfNeeded();
    });
}
