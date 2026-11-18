#line 1 "/Users/touchworld/Documents/iOSDisassembler/hook/bilibili/BiliBiliMApp/BiliBiliMDDylib/Logos/Setting/NJHD2Setting.xm"


#import <UIKit/UIKit.h>
#import "NJSettingViewController.h"

@interface BBHD2PhoneSettingMainVC : UIViewController <UITableViewDelegate, UITableViewDataSource>

@property (retain, nonatomic) UITableView *tableView;

- (BOOL)nj_isSettingViewController;

@end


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

@class BBHD2PhoneSettingMainVC; 
static void (*_logos_orig$_ungrouped$BBHD2PhoneSettingMainVC$viewDidLoad)(_LOGOS_SELF_TYPE_NORMAL BBHD2PhoneSettingMainVC* _LOGOS_SELF_CONST, SEL); static void _logos_method$_ungrouped$BBHD2PhoneSettingMainVC$viewDidLoad(_LOGOS_SELF_TYPE_NORMAL BBHD2PhoneSettingMainVC* _LOGOS_SELF_CONST, SEL); static BOOL _logos_method$_ungrouped$BBHD2PhoneSettingMainVC$nj_isSettingViewController(_LOGOS_SELF_TYPE_NORMAL BBHD2PhoneSettingMainVC* _LOGOS_SELF_CONST, SEL); static void _logos_method$_ungrouped$BBHD2PhoneSettingMainVC$pluginItemClick(_LOGOS_SELF_TYPE_NORMAL BBHD2PhoneSettingMainVC* _LOGOS_SELF_CONST, SEL); 

#line 14 "/Users/touchworld/Documents/iOSDisassembler/hook/bilibili/BiliBiliMApp/BiliBiliMDDylib/Logos/Setting/NJHD2Setting.xm"


static void _logos_method$_ungrouped$BBHD2PhoneSettingMainVC$viewDidLoad(_LOGOS_SELF_TYPE_NORMAL BBHD2PhoneSettingMainVC* _LOGOS_SELF_CONST __unused self, SEL __unused _cmd) {
    _logos_orig$_ungrouped$BBHD2PhoneSettingMainVC$viewDidLoad(self, _cmd);
    
    if (![self nj_isSettingViewController]) {
        return;
    }
    
    NSArray<UIBarButtonItem *> *rightBarButtonItems = self.navigationItem.rightBarButtonItems;
    if (!rightBarButtonItems) {
        rightBarButtonItems = @[];
    }
    UIBarButtonItem *pluginItem = [[UIBarButtonItem alloc] initWithTitle:@"插件" style:UIBarButtonItemStylePlain target:self action:@selector(pluginItemClick)];
    rightBarButtonItems = [rightBarButtonItems arrayByAddingObject:pluginItem];
    self.navigationItem.rightBarButtonItems = rightBarButtonItems;
}



static BOOL _logos_method$_ungrouped$BBHD2PhoneSettingMainVC$nj_isSettingViewController(_LOGOS_SELF_TYPE_NORMAL BBHD2PhoneSettingMainVC* _LOGOS_SELF_CONST __unused self, SEL __unused _cmd) {
    return [self.navigationItem.title isEqualToString:@"设置"];
}



static void _logos_method$_ungrouped$BBHD2PhoneSettingMainVC$pluginItemClick(_LOGOS_SELF_TYPE_NORMAL BBHD2PhoneSettingMainVC* _LOGOS_SELF_CONST __unused self, SEL __unused _cmd) {
    NJSettingViewController *vc = [[NJSettingViewController alloc] init];

    [self.navigationController pushViewController:vc animated:YES];
}
static __attribute__((constructor)) void _logosLocalInit() {
{Class _logos_class$_ungrouped$BBHD2PhoneSettingMainVC = objc_getClass("BBHD2PhoneSettingMainVC"); { MSHookMessageEx(_logos_class$_ungrouped$BBHD2PhoneSettingMainVC, @selector(viewDidLoad), (IMP)&_logos_method$_ungrouped$BBHD2PhoneSettingMainVC$viewDidLoad, (IMP*)&_logos_orig$_ungrouped$BBHD2PhoneSettingMainVC$viewDidLoad);}{ char _typeEncoding[1024]; unsigned int i = 0; memcpy(_typeEncoding + i, @encode(BOOL), strlen(@encode(BOOL))); i += strlen(@encode(BOOL)); _typeEncoding[i] = '@'; i += 1; _typeEncoding[i] = ':'; i += 1; _typeEncoding[i] = '\0'; class_addMethod(_logos_class$_ungrouped$BBHD2PhoneSettingMainVC, @selector(nj_isSettingViewController), (IMP)&_logos_method$_ungrouped$BBHD2PhoneSettingMainVC$nj_isSettingViewController, _typeEncoding); }{ char _typeEncoding[1024]; unsigned int i = 0; _typeEncoding[i] = 'v'; i += 1; _typeEncoding[i] = '@'; i += 1; _typeEncoding[i] = ':'; i += 1; _typeEncoding[i] = '\0'; class_addMethod(_logos_class$_ungrouped$BBHD2PhoneSettingMainVC, @selector(pluginItemClick), (IMP)&_logos_method$_ungrouped$BBHD2PhoneSettingMainVC$pluginItemClick, _typeEncoding); }} }
#line 45 "/Users/touchworld/Documents/iOSDisassembler/hook/bilibili/BiliBiliMApp/BiliBiliMDDylib/Logos/Setting/NJHD2Setting.xm"
