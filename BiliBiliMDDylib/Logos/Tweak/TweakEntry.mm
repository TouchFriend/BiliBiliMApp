#line 1 "/Users/touchworld/Documents/iOSDisassembler/hook/bilibili/BiliBiliTweak/BiliBiliTweak/src/Tweak/TweakEntry.xm"
#import <UIKit/UIKit.h>
#import "NJCommonDefine.h"

UIKIT_EXTERN void tweakEntry();

__attribute__((constructor))
static void load(void) {
    tweakEntry();
}
