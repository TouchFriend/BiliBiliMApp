//
//  NJSettingViewController.m
//  BiliBiliTweak
//
//  Created by touchWorld on 2026/11/10.
//

#import "NJSettingViewController.h"
#import "View+MASAdditions.h"
#import "NJSettingSkullViewModel.h"
#import "NJSettingSkullTableViewCell.h"
#import "NJSettingBizHandler.h"
#import "NJSettingDefine.h"
#import "NJSettingSwitchTableViewCell.h"
#import "NJSettingArrowTableViewCell.h"
#import "NJSettingSeparatorHeaderView.h"
#import "NJSettingSectionViewModel.h"
#import "NJSettingSeparatorFooterView.h"

@interface NJSettingViewController () <
    UITableViewDelegate,
    UITableViewDataSource
>

@property (nonatomic, strong) UITableView *tableView;
/// 处理业务
@property (nonatomic, strong) NJSettingBizHandler *bizHandler;


@end

@implementation NJSettingViewController

#pragma mark - Life Cycle

- (void)viewDidLoad {
    [super viewDidLoad];

    [self setupUI];
    [self setupConstraints];
}

#pragma mark - UI

- (void)setupUI {
    self.title = @"插件";
    self.view.backgroundColor = UIColor.systemBackgroundColor;

    [self.view addSubview:self.tableView];
    
    self.bizHandler = [[NJSettingBizHandler alloc] initWithSettingViewController:self tableView:self.tableView];
    [self registerCell:self.tableView];
}

- (void)setupConstraints {
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.view);
    }];
}

#pragma mark - Lazy Load

- (UITableView *)tableView {
    if (!_tableView) {
        _tableView = [[UITableView alloc] initWithFrame:CGRectZero
                                                  style:UITableViewStyleGrouped];

        _tableView.delegate = self;
        _tableView.dataSource = self;

        _tableView.backgroundColor = UIColor.systemGroupedBackgroundColor;
        _tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        
        _tableView.estimatedSectionHeaderHeight = 0;
        _tableView.estimatedSectionFooterHeight = 0;
        _tableView.sectionHeaderHeight = CGFLOAT_MIN;
        _tableView.sectionFooterHeight = CGFLOAT_MIN;
        _tableView.tableHeaderView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 0, CGFLOAT_MIN)];
        _tableView.tableFooterView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 0, CGFLOAT_MIN)];
    }

    return _tableView;
}

#pragma mark - UITableViewDataSource

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return self.settingDatas.count;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    NJSettingSectionViewModel *setionVM = self.settingDatas[section];
    return setionVM.cellViewModels.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    NJSettingSectionViewModel *setionVM = self.settingDatas[indexPath.section];
    NJSettingSkullViewModel *viewModel = setionVM.cellViewModels[indexPath.row];
    NSString *reuseIdentifier = viewModel.cellId;
    NJSettingSkullTableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:reuseIdentifier
                                    forIndexPath:indexPath];
    cell.eventManager = self.bizHandler.eventManager;
    [cell bindViewModel:viewModel];
    return cell;
}

#pragma mark - UITableViewDelegate

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    
    NJSettingSectionViewModel *setionVM = self.settingDatas[indexPath.section];
    NJSettingSkullViewModel *viewModel = setionVM.cellViewModels[indexPath.row];
    [self.bizHandler handleBizWithViewModel:viewModel];
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    return 44;
}

- (UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section {
    NJSettingSectionViewModel *setionVM = self.settingDatas[section];
    NJSettingSectionHeaderViewModel *headerVM = setionVM.headerViewModel;
    NJSettingSeparatorHeaderView *headerView = [tableView dequeueReusableHeaderFooterViewWithIdentifier:NJ_SEPARATOR_HEADER_ID];
    [headerView bindViewModel:headerVM];
    return headerView;
}

- (CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section {
    NJSettingSectionViewModel *setionVM = self.settingDatas[section];
    NJSettingSectionHeaderViewModel *headerVM = setionVM.headerViewModel;
    return headerVM.height;
}

- (UIView *)tableView:(UITableView *)tableView viewForFooterInSection:(NSInteger)section {
    NJSettingSectionViewModel *setionVM = self.settingDatas[section];
    NJSettingSectionFooterViewModel *footerVM = setionVM.footerViewModel;
    NJSettingSeparatorFooterView *footerView = [tableView dequeueReusableHeaderFooterViewWithIdentifier:NJ_SEPARATOR_FOOTER_ID];
    [footerView bindViewModel:footerVM];
    return footerView;
}

- (CGFloat)tableView:(UITableView *)tableView heightForFooterInSection:(NSInteger)section {
    NJSettingSectionViewModel *setionVM = self.settingDatas[section];
    NJSettingSectionFooterViewModel *footerVM = setionVM.footerViewModel;
    return footerVM.height;
}

#pragma mark - Private
// 设置数据
- (NSArray<NJSettingSectionViewModel *> *)settingDatas {
    return self.bizHandler.settingDatas;
}

// 注册cell
- (void)registerCell:(UITableView *)tableView {
    // register cell
    [tableView registerClass:[NJSettingSwitchTableViewCell class] forCellReuseIdentifier:NJ_SWITCH_CELL_ID];
    [tableView registerClass:[NJSettingSkullTableViewCell class] forCellReuseIdentifier:NJ_COMMON_CELL_ID];
    [tableView registerClass:[NJSettingArrowTableViewCell class] forCellReuseIdentifier:NJ_ARROW_CELL_ID];
    
    // register Header
    [tableView registerClass:[NJSettingSeparatorHeaderView class] forHeaderFooterViewReuseIdentifier:NJ_SEPARATOR_HEADER_ID];

    // register Footer
    [tableView registerClass:[NJSettingSeparatorFooterView class] forHeaderFooterViewReuseIdentifier:NJ_SEPARATOR_FOOTER_ID];
}

// 屏幕旋转
- (void)viewWillTransitionToSize:(CGSize)size withTransitionCoordinator:(id<UIViewControllerTransitionCoordinator>)coordinator {
    [[self.bizHandler shareManager] viewWillTransitionToSize:size withTransitionCoordinator:coordinator];
}


@end
