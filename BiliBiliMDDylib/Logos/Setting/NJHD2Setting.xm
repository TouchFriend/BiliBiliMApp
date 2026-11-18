// HD设置页面

#import <UIKit/UIKit.h>
#import "NJSettingViewController.h"

@interface BBHD2PhoneSettingMainVC : UIViewController <UITableViewDelegate, UITableViewDataSource>

@property (retain, nonatomic) UITableView *tableView;
// 是否是设置页面
- (BOOL)nj_isSettingViewController;

@end

%hook BBHD2PhoneSettingMainVC

- (void)viewDidLoad {
    %orig;
    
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

// 是否是设置页面
%new
- (BOOL)nj_isSettingViewController {
    return [self.navigationItem.title isEqualToString:@"设置"];
}

// 点击插件按钮
%new
- (void)pluginItemClick {
    NJSettingViewController *vc = [[NJSettingViewController alloc] init];

    [self.navigationController pushViewController:vc animated:YES];
}
