
#import <UIKit/UIKit.h>
#include <mach-o/dyld.h>
#import <CydiaSubstrate/CydiaSubstrate.h>
#import <dlfcn.h>
#import "BBPlayerPlayerRateModel.h"
#import "NJCommonDefine.h"
#import "BBPlayerObject.h"
#import "NJPluginInfo.h"
#import "BBPlayerObject.h"
#import <objc/message.h>
#import "BiliBiliTweak-Swift.h"

%group App

/// 视频播放器
@interface IJKFFMoviePlayerControllerFFPlay : NSObject

@property (readonly, nonatomic) float realPlaybackRate;
@property (readonly, nonatomic) float maxPlaybackRate;
@property (nonatomic) float playbackRate;

@end

%hook IJKFFMoviePlayerControllerFFPlay

- (void)setPlaybackRate:(float)playbackRate {
    %orig;
    NSLog(@"%@:%@-%p-%s-inputPlaybackRate:%lf-changedPlaybackRate:%lf-realPlaybackRate:%lf-maxPlaybackRate:%lf", nj_logPrefix, NSStringFromClass([(id)self class]), self, __FUNCTION__, playbackRate, self.playbackRate, self.realPlaybackRate, self.maxPlaybackRate);
}

%end

// 播放速度模型
%hook BBPlayerPlayerRateModel

- (NSString *)description {
    return [NSString stringWithFormat:@"<%@: %p; value = %f; text = %@>",
            NSStringFromClass([self class]),
            self,
            self.value,
            self.text ?: @"(null)"];
}

%end

// [竖屏视频-全屏播放]的播放速度

@interface VKSettingViewTabModel : NSObject

@property (nonatomic, copy) NSString *icon;
@property (nonatomic) CGSize itemsSize;
/// 播放速度数组
@property (nonatomic, copy) NSArray *items;
/// 选中索引
@property (nonatomic) long long selectedIndex;
@property (nonatomic, copy) NSString *dynamicSelectedString;
@property (nonatomic) _Bool enableRepeatSelect;
/// 更改播放速度的闭包
@property (nonatomic, copy) id selectChangeCallback;

@end

@interface BBPlayerPlaySettingWidgetV2 : BBPlayerObject


@end

%hook BBPlayerPlaySettingWidgetV2

- (id)playbackRate:(id)model {

    // 1. 执行原方法
    VKSettingViewTabModel *tab = %orig;

    if (!tab) {
        return nil;
    }

    // 2. 替换播放速度数组
    NSArray<NSString *> *rates = @[
        @"0.5",
        @"1.0",
        @"1.25",
        @"1.5",
        @"2.0",
        @"3.0"
    ];

    // TabModel.items = rates
    tab.items = rates;

    // 3. 获取当前播放速度
    BBPlayerContext *context = [self context];

    BBPlayerPlayback *playback = [context playback];

    double currentRate = [playback playbackRate];

    // 4. 重新计算选中索引
    NSInteger selectedIndex = -1;

    for (NSUInteger i = 0; i < rates.count; i++) {

        double rate = rates[i].floatValue;

        if (rate == currentRate) {
            selectedIndex = (NSInteger)i;
            break;
        }
    }

    // TabModel.selectedIndex = selectedIndex
    tab.selectedIndex = selectedIndex;

    // 5. 替换回调
    __weak typeof(self) weakSelf = self;

    void (^callback)(NSUInteger) = ^(NSUInteger index) {

        __strong typeof(weakSelf) strongSelf = weakSelf;

        if (!strongSelf) {
            return;
        }

        if (index >= rates.count) {
            return;
        }

        NSString *rateString = rates[index];
        double newRate = rateString.floatValue;

        // 获取 rateValueServiceProxy
        id proxy = ((id (*)(id, SEL))objc_msgSend)(
            strongSelf,
            @selector(rateValueServiceProxy)
        );

        // 设置代理播放速度
        ((void (*)(id, SEL, double))objc_msgSend)(
            proxy,
            @selector(setPlaybackRate:),
            newRate
        );

        // 获取当前实际播放速度
        id currentContext = ((id (*)(id, SEL))objc_msgSend)(
            strongSelf,
            @selector(context)
        );

        id currentPlayback = ((id (*)(id, SEL))objc_msgSend)(
            currentContext,
            @selector(playback)
        );

        double oldRate = ((double (*)(id, SEL))objc_msgSend)(
            currentPlayback,
            @selector(playbackRate)
        );

        // 只有播放速度发生变化时，才设置实际播放速度并显示 Toast
        if (oldRate != newRate) {

            ((void (*)(id, SEL, double))objc_msgSend)(
                currentPlayback,
                @selector(setPlaybackRate:),
                newRate
            );

            // 显示 Toast
            id toastService = ((id (*)(id, SEL))objc_msgSend)(
                currentContext,
                @selector(toastWidgetService)
            );

            NSString *toastText = [NSString stringWithFormat:@"%@X", rateString];

            ((void (*)(id, SEL, id))objc_msgSend)(
                toastService,
                @selector(showCenterToastWithText:),
                toastText
            );
        }

        // 关闭播放设置弹窗
        id featureService = ((id (*)(id, SEL))objc_msgSend)(
            currentContext,
            @selector(featureWidgetService)
        );

        ((void (*)(id, SEL, BOOL))objc_msgSend)(
            featureService,
            @selector(popWidgetAnimated:),
            YES
        );
    };

    // TabModel.selectChangeCallback = callback
    tab.selectChangeCallback = callback;

    return tab;
}

%end


%end

%ctor {
    if (NJ_MASTER_SWITCH_VALUE && [NJChangePlaybackRateTool compatibleCurrentSystemVersion]) {
        %init(App, VKSettingViewTabModel = objc_getClass("_TtC13VKSettingView8TabModel"));
    }
}
