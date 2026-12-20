#line 1 "/Users/touchworld/Documents/iOSDisassembler/hook/bilibili/BiliBiliMApp/BiliBiliMDDylib/Logos/Detail/PlaybackRate/NJPlaybackRate.xm"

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


#include <substrate.h>
#if defined(__clang__)
#if __has_feature(objc_arc)
#define _LOGOS_SELF_TYPE_NORMAL __unsafe_unretained
#define _LOGOS_SELF_TYPE_INIT __attribute__((ns_consumed))
#define _LOGOS_SELF_CONST const
#define _LOGOS_RETURN_RETAINED __attribute__((ns_returns_retained))
#else
#define _LOGOS_SELF_TYPE_NORMAL
#define _LOGOS_SELF_TYPE_INIT
#define _LOGOS_SELF_CONST
#define _LOGOS_RETURN_RETAINED
#endif
#else
#define _LOGOS_SELF_TYPE_NORMAL
#define _LOGOS_SELF_TYPE_INIT
#define _LOGOS_SELF_CONST
#define _LOGOS_RETURN_RETAINED
#endif

__asm__(".linker_option \"-framework\", \"CydiaSubstrate\"");

@class BBPlayerPlayerRateModel; @class IJKFFMoviePlayerControllerFFPlay; @class BBPlayerPlaySettingWidgetV2; 


#line 14 "/Users/touchworld/Documents/iOSDisassembler/hook/bilibili/BiliBiliMApp/BiliBiliMDDylib/Logos/Detail/PlaybackRate/NJPlaybackRate.xm"
static void (*_logos_orig$App$IJKFFMoviePlayerControllerFFPlay$setPlaybackRate$)(_LOGOS_SELF_TYPE_NORMAL IJKFFMoviePlayerControllerFFPlay* _LOGOS_SELF_CONST, SEL, float); static void _logos_method$App$IJKFFMoviePlayerControllerFFPlay$setPlaybackRate$(_LOGOS_SELF_TYPE_NORMAL IJKFFMoviePlayerControllerFFPlay* _LOGOS_SELF_CONST, SEL, float); static NSString * (*_logos_orig$App$BBPlayerPlayerRateModel$description)(_LOGOS_SELF_TYPE_NORMAL BBPlayerPlayerRateModel* _LOGOS_SELF_CONST, SEL); static NSString * _logos_method$App$BBPlayerPlayerRateModel$description(_LOGOS_SELF_TYPE_NORMAL BBPlayerPlayerRateModel* _LOGOS_SELF_CONST, SEL); static id (*_logos_orig$App$BBPlayerPlaySettingWidgetV2$playbackRate$)(_LOGOS_SELF_TYPE_NORMAL BBPlayerPlaySettingWidgetV2* _LOGOS_SELF_CONST, SEL, id); static id _logos_method$App$BBPlayerPlaySettingWidgetV2$playbackRate$(_LOGOS_SELF_TYPE_NORMAL BBPlayerPlaySettingWidgetV2* _LOGOS_SELF_CONST, SEL, id); 


@interface IJKFFMoviePlayerControllerFFPlay : NSObject

@property (readonly, nonatomic) float realPlaybackRate;
@property (readonly, nonatomic) float maxPlaybackRate;
@property (nonatomic) float playbackRate;

@end



static void _logos_method$App$IJKFFMoviePlayerControllerFFPlay$setPlaybackRate$(_LOGOS_SELF_TYPE_NORMAL IJKFFMoviePlayerControllerFFPlay* _LOGOS_SELF_CONST __unused self, SEL __unused _cmd, float playbackRate) {
    _logos_orig$App$IJKFFMoviePlayerControllerFFPlay$setPlaybackRate$(self, _cmd, playbackRate);
    NSLog(@"%@:%@-%p-%s-inputPlaybackRate:%lf-changedPlaybackRate:%lf-realPlaybackRate:%lf-maxPlaybackRate:%lf", nj_logPrefix, NSStringFromClass([(id)self class]), self, __FUNCTION__, playbackRate, self.playbackRate, self.realPlaybackRate, self.maxPlaybackRate);
}






static NSString * _logos_method$App$BBPlayerPlayerRateModel$description(_LOGOS_SELF_TYPE_NORMAL BBPlayerPlayerRateModel* _LOGOS_SELF_CONST __unused self, SEL __unused _cmd) {
    return [NSString stringWithFormat:@"<%@: %p; value = %f; text = %@>",
            NSStringFromClass([self class]),
            self,
            self.value,
            self.text ?: @"(null)"];
}





@interface VKSettingViewTabModel : NSObject

@property (nonatomic, copy) NSString *icon;
@property (nonatomic) CGSize itemsSize;

@property (nonatomic, copy) NSArray *items;

@property (nonatomic) long long selectedIndex;
@property (nonatomic, copy) NSString *dynamicSelectedString;
@property (nonatomic) _Bool enableRepeatSelect;

@property (nonatomic, copy) id selectChangeCallback;

@end

@interface BBPlayerPlaySettingWidgetV2 : BBPlayerObject


@end



static id _logos_method$App$BBPlayerPlaySettingWidgetV2$playbackRate$(_LOGOS_SELF_TYPE_NORMAL BBPlayerPlaySettingWidgetV2* _LOGOS_SELF_CONST __unused self, SEL __unused _cmd, id model) {

    
    VKSettingViewTabModel *tab = _logos_orig$App$BBPlayerPlaySettingWidgetV2$playbackRate$(self, _cmd, model);

    if (!tab) {
        return nil;
    }

    
    NSArray<NSString *> *rates = @[
        @"0.5",
        @"1.0",
        @"1.25",
        @"1.5",
        @"2.0",
        @"3.0"
    ];

    
    tab.items = rates;

    
    BBPlayerContext *context = [self context];

    BBPlayerPlayback *playback = [context playback];

    double currentRate = [playback playbackRate];

    
    NSInteger selectedIndex = -1;

    for (NSUInteger i = 0; i < rates.count; i++) {

        double rate = rates[i].floatValue;

        if (rate == currentRate) {
            selectedIndex = (NSInteger)i;
            break;
        }
    }

    
    tab.selectedIndex = selectedIndex;

    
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

        
        id proxy = ((id (*)(id, SEL))objc_msgSend)(
            strongSelf,
            @selector(rateValueServiceProxy)
        );

        
        ((void (*)(id, SEL, double))objc_msgSend)(
            proxy,
            @selector(setPlaybackRate:),
            newRate
        );

        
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

        
        if (oldRate != newRate) {

            ((void (*)(id, SEL, double))objc_msgSend)(
                currentPlayback,
                @selector(setPlaybackRate:),
                newRate
            );

            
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

    
    tab.selectChangeCallback = callback;

    return tab;
}






static __attribute__((constructor)) void _logosLocalCtor_fee76c83(int __unused argc, char __unused **argv, char __unused **envp) {
    if (NJ_MASTER_SWITCH_VALUE && [NJChangePlaybackRateTool compatibleCurrentSystemVersion]) {
        {Class _logos_class$App$IJKFFMoviePlayerControllerFFPlay = objc_getClass("IJKFFMoviePlayerControllerFFPlay"); { MSHookMessageEx(_logos_class$App$IJKFFMoviePlayerControllerFFPlay, @selector(setPlaybackRate:), (IMP)&_logos_method$App$IJKFFMoviePlayerControllerFFPlay$setPlaybackRate$, (IMP*)&_logos_orig$App$IJKFFMoviePlayerControllerFFPlay$setPlaybackRate$);}Class _logos_class$App$BBPlayerPlayerRateModel = objc_getClass("BBPlayerPlayerRateModel"); { MSHookMessageEx(_logos_class$App$BBPlayerPlayerRateModel, @selector(description), (IMP)&_logos_method$App$BBPlayerPlayerRateModel$description, (IMP*)&_logos_orig$App$BBPlayerPlayerRateModel$description);}Class _logos_class$App$BBPlayerPlaySettingWidgetV2 = objc_getClass("BBPlayerPlaySettingWidgetV2"); { MSHookMessageEx(_logos_class$App$BBPlayerPlaySettingWidgetV2, @selector(playbackRate:), (IMP)&_logos_method$App$BBPlayerPlaySettingWidgetV2$playbackRate$, (IMP*)&_logos_orig$App$BBPlayerPlaySettingWidgetV2$playbackRate$);}}
    }
}
