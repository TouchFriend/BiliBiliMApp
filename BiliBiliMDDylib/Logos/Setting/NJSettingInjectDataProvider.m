//
//  NJSettingInjectDataProvider.m
//  BiliBiliTweak
//
//  Created by touchWorld on 2025/8/13.
//

#import "NJSettingInjectDataProvider.h"
#import "NJSettingSkullViewModel.h"
#import "NJSettingDefine.h"
#import "NJPluginInfo.h"
#import "NJSettingSwitchViewModel.h"
#import "NJCommonDefine.h"
#import "NJSettingCache.h"
#import "NJInlineSettingModel.h"
#import "NJSettingSectionViewModel.h"

/// 没有标题的分组头部高度
#define NJ_SECTION_HEADER_NO_TITLE_HEIGHT 12
/// 有标题的分组头部高度
#define NJ_SECTION_HEADER_TITLE_HEIGHT 27
/// 分组尾部高度
#define NJ_SECTION_FOOTER_HEIGHT 4

@implementation NJSettingInjectDataProvider


/// 设置数据
- (NSArray<NJSettingSectionViewModel *> *)settingDatas {
    NSMutableArray *datas = [NSMutableArray array];
    [datas addObject:[self mainSwitchSection]];
    [datas addObject:[self bottomBarSection]];
    [datas addObject:[self tabSection]];
    [datas addObject:[self liveSection]];
    [datas addObject:[self searchSection]];
    [datas addObject:[self otherSection]];
    return [datas copy];
}

/// 总开关
- (NJSettingSectionViewModel *)mainSwitchSection {
    NJSettingSectionHeaderViewModel *headerVM = [[NJSettingSectionHeaderViewModel alloc] init];
    headerVM.title = @"";
    headerVM.hideTitle = YES;
    headerVM.height = NJ_SECTION_HEADER_NO_TITLE_HEIGHT;
    
    NSMutableArray *datas = [NSMutableArray array];
    [datas addObject:[[NJSettingSwitchViewModel alloc] initWithBizId:NJ_MASTER_SWITCH_BIZ_ID
                                                           cellId:NJ_SWITCH_CELL_ID
                                                            title:@"总开关"
                                                                  on:NJ_MASTER_SWITCH_VALUE
                                                             saveKey:NJ_MASTER_SWITCH_KEY]];
    
    NJSettingSectionFooterViewModel *footerVM = [[NJSettingSectionFooterViewModel alloc] init];
    footerVM.height = NJ_SECTION_FOOTER_HEIGHT;
    
    NJSettingSectionViewModel *sectionVM = [[NJSettingSectionViewModel alloc] init];
    sectionVM.headerViewModel = headerVM;
    sectionVM.cellViewModels = [datas copy];
    sectionVM.footerViewModel = footerVM;
    return sectionVM;
}

/// 底部栏
- (NJSettingSectionViewModel *)bottomBarSection {
    NJSettingSectionHeaderViewModel *headerVM = [[NJSettingSectionHeaderViewModel alloc] init];
    headerVM.title = @"底部栏";
    headerVM.hideTitle = NO;
    headerVM.height = NJ_SECTION_HEADER_TITLE_HEIGHT;
    
    NSMutableArray *datas = [NSMutableArray array];
    [datas addObject:[[NJSettingSwitchViewModel alloc] initWithBizId:NJ_DYNAMIC_BIZ_ID
                                                           cellId:NJ_SWITCH_CELL_ID
                                                            title:@"关注"
                                                                  on:NJ_DYNAMIC_VALUE saveKey:NJ_DYNAMIC_KEY]];
    [datas addObject:[[NJSettingSwitchViewModel alloc] initWithBizId:NJ_PUBLISH_BIZ_ID
                                                           cellId:NJ_SWITCH_CELL_ID
                                                            title:@"发布(+)"
                                                                  on:NJ_PUBLISH_VALUE saveKey:NJ_PUBLISH_KEY]];
    [datas addObject:[[NJSettingSwitchViewModel alloc] initWithBizId:NJ_MALL_BIZ_ID
                                                           cellId:NJ_SWITCH_CELL_ID
                                                            title:@"会员购"
                                                                  on:NJ_MALL_VALUE saveKey:NJ_MALL_KEY]];
    
    NJSettingSectionFooterViewModel *footerVM = [[NJSettingSectionFooterViewModel alloc] init];
    footerVM.height = NJ_SECTION_FOOTER_HEIGHT;
    
    NJSettingSectionViewModel *sectionVM = [[NJSettingSectionViewModel alloc] init];
    sectionVM.headerViewModel = headerVM;
    sectionVM.cellViewModels = [datas copy];
    sectionVM.footerViewModel = footerVM;
    return sectionVM;
}

/// 标签
- (NJSettingSectionViewModel *)tabSection {
    NJSettingSectionHeaderViewModel *headerVM = [[NJSettingSectionHeaderViewModel alloc] init];
    headerVM.title = @"标签";
    headerVM.hideTitle = NO;
    headerVM.height = NJ_SECTION_HEADER_TITLE_HEIGHT;
    
    NSMutableArray *datas = [NSMutableArray array];
    [datas addObject:[[NJSettingSwitchViewModel alloc] initWithBizId:NJ_TAB_LIVE_BIZ_ID
                                                           cellId:NJ_SWITCH_CELL_ID
                                                            title:@"直播"
                                                                  on:NJ_TAB_LIVE_VALUE saveKey:NJ_TAB_LIVE_KEY]];
    [datas addObject:[[NJSettingSwitchViewModel alloc] initWithBizId:NJ_TAB_RCMD_BIZ_ID
                                                           cellId:NJ_SWITCH_CELL_ID
                                                            title:@"推荐"
                                                                  on:NJ_TAB_RCMD_VALUE saveKey:NJ_TAB_RCMD_KEY]];
    [datas addObject:[[NJSettingSwitchViewModel alloc] initWithBizId:NJ_TAB_HOT_BIZ_ID
                                                           cellId:NJ_SWITCH_CELL_ID
                                                            title:@"热门"
                                                                  on:NJ_TAB_HOT_VALUE saveKey:NJ_TAB_HOT_KEY]];
    [datas addObject:[[NJSettingSwitchViewModel alloc] initWithBizId:NJ_TAB_BANGUMI_BIZ_ID
                                                           cellId:NJ_SWITCH_CELL_ID
                                                            title:@"动画"
                                                                  on:NJ_TAB_BANGUMI_VALUE saveKey:NJ_TAB_BANGUMI_KEY]];
    [datas addObject:[[NJSettingSwitchViewModel alloc] initWithBizId:NJ_TAB_CINEMA_BIZ_ID
                                                           cellId:NJ_SWITCH_CELL_ID
                                                            title:@"影视"
                                                                  on:NJ_TAB_CINEMA_VALUE saveKey:NJ_TAB_CINEMA_KEY]];
    
    NJSettingSectionFooterViewModel *footerVM = [[NJSettingSectionFooterViewModel alloc] init];
    footerVM.height = NJ_SECTION_FOOTER_HEIGHT;
    
    NJSettingSectionViewModel *sectionVM = [[NJSettingSectionViewModel alloc] init];
    sectionVM.headerViewModel = headerVM;
    sectionVM.cellViewModels = [datas copy];
    sectionVM.footerViewModel = footerVM;
    return sectionVM;
}

/// 直播
- (NJSettingSectionViewModel *)liveSection {
    NJSettingSectionHeaderViewModel *headerVM = [[NJSettingSectionHeaderViewModel alloc] init];
    headerVM.title = @"直播";
    headerVM.hideTitle = NO;
    headerVM.height = NJ_SECTION_HEADER_TITLE_HEIGHT;
    
    NSMutableArray *datas = [NSMutableArray array];
    [datas addObject:[[NJSettingSwitchViewModel alloc] initWithBizId:NJ_LIVE_USER_COUNT_BIZ_ID
                                                           cellId:NJ_SWITCH_CELL_ID
                                                            title:@"直播间观看人数"
                                                                  on:NJ_LIVE_USER_COUNT_VALUE saveKey:NJ_LIVE_USER_COUNT_KEY]];
    [datas addObject:[[NJSettingSwitchViewModel alloc] initWithBizId:NJ_LIVE_REVENUE_CARD_BIZ_ID
                                                           cellId:NJ_SWITCH_CELL_ID
                                                            title:@"收入面板（包含礼物、SC留言）"
                                                                  on:NJ_LIVE_REVENUE_CARD_VALUE saveKey:NJ_LIVE_REVENUE_CARD_KEY]];
    
    NJSettingSectionFooterViewModel *footerVM = [[NJSettingSectionFooterViewModel alloc] init];
    footerVM.height = NJ_SECTION_FOOTER_HEIGHT;
    
    NJSettingSectionViewModel *sectionVM = [[NJSettingSectionViewModel alloc] init];
    sectionVM.headerViewModel = headerVM;
    sectionVM.cellViewModels = [datas copy];
    sectionVM.footerViewModel = footerVM;
    return sectionVM;
}

/// 搜索
- (NJSettingSectionViewModel *)searchSection {
    NJSettingSectionHeaderViewModel *headerVM = [[NJSettingSectionHeaderViewModel alloc] init];
    headerVM.title = @"搜索";
    headerVM.hideTitle = NO;
    headerVM.height = NJ_SECTION_HEADER_TITLE_HEIGHT;
    
    NSMutableArray *datas = [NSMutableArray array];
    [datas addObject:[[NJSettingSwitchViewModel alloc] initWithBizId:NJ_HOME_SEARCH_BAR_KEYWORD_BIZ_ID
                                                           cellId:NJ_SWITCH_CELL_ID
                                                            title:@"搜索关键字"
                                                                  on:NJ_HOME_SEARCH_BAR_KEYWORD_VALUE saveKey:NJ_HOME_SEARCH_BAR_KEYWORD_KEY]];
    [datas addObject:[[NJSettingSwitchViewModel alloc] initWithBizId:NJ_SEARCH_RESULT_RECOMMEND_BIZ_ID
                                                           cellId:NJ_SWITCH_CELL_ID
                                                            title:@"搜索发现"
                                                                  on:NJ_SEARCH_RESULT_RECOMMEND_VALUE saveKey:NJ_SEARCH_RESULT_RECOMMEND_KEY]];
    [datas addObject:[[NJSettingSwitchViewModel alloc] initWithBizId:NJ_SEARCH_RESULT_TRENDING_BIZ_ID
                                                           cellId:NJ_SWITCH_CELL_ID
                                                            title:@"bilibili热搜"
                                                                  on:NJ_SEARCH_RESULT_TRENDING_VALUE saveKey:NJ_SEARCH_RESULT_TRENDING_KEY]];
    
    NJSettingSectionFooterViewModel *footerVM = [[NJSettingSectionFooterViewModel alloc] init];
    footerVM.height = NJ_SECTION_FOOTER_HEIGHT;
    
    NJSettingSectionViewModel *sectionVM = [[NJSettingSectionViewModel alloc] init];
    sectionVM.headerViewModel = headerVM;
    sectionVM.cellViewModels = [datas copy];
    sectionVM.footerViewModel = footerVM;
    return sectionVM;
}

/// 其他
- (NJSettingSectionViewModel *)otherSection {
    NJSettingSectionHeaderViewModel *headerVM = [[NJSettingSectionHeaderViewModel alloc] init];
    headerVM.title = @"其他";
    headerVM.hideTitle = NO;
    headerVM.height = NJ_SECTION_HEADER_TITLE_HEIGHT;
    
    NSMutableArray *datas = [NSMutableArray array];
    [datas addObject:[[NJSettingSwitchViewModel alloc] initWithBizId:NJ_UNUSED_SERVICE_BIZ_ID
                                                           cellId:NJ_SWITCH_CELL_ID
                                                            title:@"我的-不常用服务"
                                                                  on:NJ_UNUSED_SERVICE_VALUE saveKey:NJ_UNUSED_SERVICE_KEY]];
    [datas addObject:[self defaultPlaybackRate]];
    [datas addObject:[self followDefaultTab]];
    [datas addObject:[[NJSettingSwitchViewModel alloc] initWithBizId:NJ_AUTO_RECEIVE_COUPON_BIZ_ID
                                                           cellId:NJ_SWITCH_CELL_ID
                                                            title:@"自动领取大会员福利"
                                                                  on:NJ_AUTO_RECEIVE_COUPON_VALUE saveKey:NJ_AUTO_RECEIVE_COUPON_KEY]];
    if (NSClassFromString(@"BBPhoneDownloadVC")) {
        [datas addObject:[[NJSettingSkullViewModel alloc] initWithBizId:NJ_SHARE_VIDEO_BIZ_ID
                                                                 cellId:NJ_COMMON_CELL_ID
                                                                  title:@"分享视频"]];
    }
    [datas addObject:[[NJSettingSwitchViewModel alloc] initWithBizId:NJ_VERTICAL_SCREEN_MODE_BIZ_ID
                                                           cellId:NJ_SWITCH_CELL_ID
                                                            title:@"竖屏模式"
                                                                  on:NJ_VERTICAL_SCREEN_MODE_VALUE saveKey:NJ_VERTICAL_SCREEN_MODE_KEY]];
    [datas addObject:[[NJSettingSkullViewModel alloc] initWithBizId:NJ_SHARE_DATA_BIZ_ID
                                                             cellId:NJ_COMMON_CELL_ID
                                                              title:@"分享数据"]];
    [datas addObject:[self version]];
    [datas addObject:[[NJSettingSkullViewModel alloc] initWithBizId:NJ_OFFICIAL_WEBSITE_BIZ_ID
                                                             cellId:NJ_COMMON_CELL_ID
                                                              title:@"官网"]];
    
    NJSettingSectionFooterViewModel *footerVM = [[NJSettingSectionFooterViewModel alloc] init];
    footerVM.height = CGFLOAT_MIN;
    
    NJSettingSectionViewModel *sectionVM = [[NJSettingSectionViewModel alloc] init];
    sectionVM.headerViewModel = headerVM;
    sectionVM.cellViewModels = [datas copy];
    sectionVM.footerViewModel = footerVM;
    return sectionVM;
}

/// 默认播放速度
- (NJSettingSkullViewModel *)defaultPlaybackRate {
    NJSettingSkullViewModel *model = [[NJSettingSkullViewModel alloc] initWithBizId:NJ_DEFAULT_PLAYBACK_RATE
                                                                             cellId:NJ_ARROW_CELL_ID
                                                                              title:@"默认播放速度"];
    model.subTitle = [[NJSettingCache sharedInstance] defaultPlaybackRate];
    return model;
}

/// 关注页的默认版块
- (NJSettingSkullViewModel *)followDefaultTab {
    NJSettingSkullViewModel *model = [[NJSettingSkullViewModel alloc] initWithBizId:NJ_FOLLOW_DEFAULT_TAB
                                                                             cellId:NJ_ARROW_CELL_ID
                                                                              title:@"关注页的默认版块"];
    model.subTitle = [self followDefaultTabSubTitle];
    return model;
}

- (NSString *)followDefaultTabSubTitle {
    NSString *followDefaultTab = [[NJSettingCache sharedInstance] followDefaultTab];
    NSArray<NJInlineSettingModel *> *tabs = [self followTabs];
    for (NJInlineSettingModel *model in tabs) {
        if ([model.bizId isEqualToString:followDefaultTab]) {
            return model.title;
        }
    }
    return @"";
}

/// 关注的版块数据
- (NSArray<NJInlineSettingModel *> *)followTabs {
    NSMutableArray<NJInlineSettingModel *> *tabs = [NSMutableArray array];
    [tabs addObject:[[NJInlineSettingModel alloc] initWithTitle:@"全部" bizId:@"all" selected:NO]];
    [tabs addObject:[[NJInlineSettingModel alloc] initWithTitle:@"视频" bizId:@"video" selected:NO]];
    return [tabs copy];
}

/// 版本
- (NJSettingSkullViewModel *)version {
    NJSettingSkullViewModel *model = [[NJSettingSkullViewModel alloc] initWithBizId:NJ_APP_VERSION_BIZ_ID
                                                                             cellId:NJ_COMMON_CELL_ID
                                                                              title:@"版本"];
    model.subTitle = [NJPluginInfo versionInfo];
    return model;
}



@end
