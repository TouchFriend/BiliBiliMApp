//
//  NJCommonDefine.h
//  BiliBiliTweak
//
//  Created by touchWorld on 2025/6/13.
//

#import <UIKit/UIKit.h>
#import "NJAsset.h"
#import "NJCommonDefineForSwift.h"
#import "NJSettingCache.h"
#import "BFCAccountUserModel.h"

NS_ASSUME_NONNULL_BEGIN


/// 设置的缓存
#define NJ_SETTING_CACHE [NJSettingCache sharedInstance].cache
/// 图片资源路径
#define NJ_IMAGE_ASSET_PATH(path) [NJAsset pathForImageAsset:path]
/// 资源路径
#define NJ_ASSET_PATH(path) [NJAsset pathForAsset:path]

/// --------------------- 用户信息 ---------------------
/// BFCUserModel
/// BFCAccountUserModel

@interface BBMallAccountManager : NSObject

@property (readonly, nonatomic) BFCAccountUserModel *userModel;
@property (readonly, copy, nonatomic) NSString *userId;

+ (id)defaultManager;

@end

#define NJ_MID [[[NSClassFromString(@"BBMallAccountManager") defaultManager] userModel] mid]
#define NJ_MID_STR [NSString stringWithFormat:@"%lld", NJ_MID]

#define NJ_UID NJ_MID
#define NJ_UID_STR NJ_MID_STR

/// --------------------- 用户信息 ---------------------



/// --------------------- 设置页面 ---------------------
/// 总开关
#define NJ_MASTER_SWITCH_KEY @"NJ_MASTER_SWITCH_KEY"
/// 总开关的值
#define NJ_MASTER_SWITCH_VALUE (![NJ_SETTING_CACHE containsObjectForKey:NJ_MASTER_SWITCH_KEY] || \
[(NSNumber *)[NJ_SETTING_CACHE objectForKey:NJ_MASTER_SWITCH_KEY] boolValue])

/// 底部栏-关注
#define NJ_DYNAMIC_KEY @"NJ_DYNAMIC_KEY"
/// 底部栏-关注的值
#define NJ_DYNAMIC_VALUE (![NJ_SETTING_CACHE containsObjectForKey:NJ_DYNAMIC_KEY] || \
[(NSNumber *)[NJ_SETTING_CACHE objectForKey:NJ_DYNAMIC_KEY] boolValue])

/// 底部栏-发布(+)
#define NJ_PUBLISH_KEY @"NJ_PUBLISH_KEY"
/// 底部栏-发布(+)的值
#define NJ_PUBLISH_VALUE ([NJ_SETTING_CACHE containsObjectForKey:NJ_PUBLISH_KEY] && \
[(NSNumber *)[NJ_SETTING_CACHE objectForKey:NJ_PUBLISH_KEY] boolValue])

/// 底部栏-会员购
#define NJ_MALL_KEY @"NJ_MALL_KEY"
/// 底部栏-会员购的值
#define NJ_MALL_VALUE ([NJ_SETTING_CACHE containsObjectForKey:NJ_MALL_KEY] && \
[(NSNumber *)[NJ_SETTING_CACHE objectForKey:NJ_MALL_KEY] boolValue])

/// 我的-不常用服务
#define NJ_UNUSED_SERVICE_KEY @"NJ_UNUSED_SERVICE_KEY"
/// 我的-不常用服务的值
#define NJ_UNUSED_SERVICE_VALUE ([NJ_SETTING_CACHE containsObjectForKey:NJ_UNUSED_SERVICE_KEY] && \
[(NSNumber *)[NJ_SETTING_CACHE objectForKey:NJ_UNUSED_SERVICE_KEY] boolValue])

/// 自动领取大会员福利
#define NJ_AUTO_RECEIVE_COUPON_KEY @"NJ_AUTO_RECEIVE_COUPON_KEY"
/// 自动领取大会员福利的值
#define NJ_AUTO_RECEIVE_COUPON_VALUE (![NJ_SETTING_CACHE containsObjectForKey:NJ_AUTO_RECEIVE_COUPON_KEY] || \
[(NSNumber *)[NJ_SETTING_CACHE objectForKey:NJ_AUTO_RECEIVE_COUPON_KEY] boolValue])

/// 竖屏模式
#define NJ_VERTICAL_SCREEN_MODE_KEY @"NJ_VERTICAL_SCREEN_MODE_KEY"
/// 竖屏模式的值
#define NJ_VERTICAL_SCREEN_MODE_VALUE ([NJ_SETTING_CACHE containsObjectForKey:NJ_VERTICAL_SCREEN_MODE_KEY] && \
[(NSNumber *)[NJ_SETTING_CACHE objectForKey:NJ_VERTICAL_SCREEN_MODE_KEY] boolValue])

/// 首页搜索框的关键字
#define NJ_HOME_SEARCH_BAR_KEYWORD_KEY @"NJ_HOME_SEARCH_BAR_KEYWORD_KEY"
/// 首页搜索框的关键字的值
#define NJ_HOME_SEARCH_BAR_KEYWORD_VALUE ([NJ_SETTING_CACHE containsObjectForKey:NJ_HOME_SEARCH_BAR_KEYWORD_KEY] && \
[(NSNumber *)[NJ_SETTING_CACHE objectForKey:NJ_HOME_SEARCH_BAR_KEYWORD_KEY] boolValue])

/// 搜索结果-搜索发现
#define NJ_SEARCH_RESULT_RECOMMEND_KEY @"NJ_SEARCH_RESULT_RECOMMEND_KEY"
/// 搜索结果-搜索发现的值
#define NJ_SEARCH_RESULT_RECOMMEND_VALUE ([NJ_SETTING_CACHE containsObjectForKey:NJ_SEARCH_RESULT_RECOMMEND_KEY] && \
[(NSNumber *)[NJ_SETTING_CACHE objectForKey:NJ_SEARCH_RESULT_RECOMMEND_KEY] boolValue])

/// 搜索结果-bilibili热搜
#define NJ_SEARCH_RESULT_TRENDING_KEY @"NJ_SEARCH_RESULT_TRENDING_KEY"
/// 搜索结果-bilibili热搜的值
#define NJ_SEARCH_RESULT_TRENDING_VALUE ([NJ_SETTING_CACHE containsObjectForKey:NJ_SEARCH_RESULT_TRENDING_KEY] && \
[(NSNumber *)[NJ_SETTING_CACHE objectForKey:NJ_SEARCH_RESULT_TRENDING_KEY] boolValue])

/// 直播-直播间的观看人数
#define NJ_LIVE_USER_COUNT_KEY @"NJ_LIVE_USER_COUNT_KEY"
/// 直播-直播间的观看人数的值
#define NJ_LIVE_USER_COUNT_VALUE ([NJ_SETTING_CACHE containsObjectForKey:NJ_LIVE_USER_COUNT_KEY] && \
[(NSNumber *)[NJ_SETTING_CACHE objectForKey:NJ_LIVE_USER_COUNT_KEY] boolValue])

/// 直播-收入面板
#define NJ_LIVE_REVENUE_CARD_KEY @"NJ_LIVE_REVENUE_CARD_KEY"
/// 直播-收入面板的值
#define NJ_LIVE_REVENUE_CARD_VALUE ([NJ_SETTING_CACHE containsObjectForKey:NJ_LIVE_REVENUE_CARD_KEY] && \
[(NSNumber *)[NJ_SETTING_CACHE objectForKey:NJ_LIVE_REVENUE_CARD_KEY] boolValue])

/// 标签-直播
#define NJ_TAB_LIVE_KEY @"NJ_TAB_LIVE_KEY"
/// 标签-直播的值
#define NJ_TAB_LIVE_VALUE (![NJ_SETTING_CACHE containsObjectForKey:NJ_TAB_LIVE_KEY] || \
[(NSNumber *)[NJ_SETTING_CACHE objectForKey:NJ_TAB_LIVE_KEY] boolValue])

/// 标签-推荐
#define NJ_TAB_RCMD_KEY @"NJ_TAB_RCMD_KEY"
/// 标签-推荐的值
#define NJ_TAB_RCMD_VALUE (![NJ_SETTING_CACHE containsObjectForKey:NJ_TAB_RCMD_KEY] || \
[(NSNumber *)[NJ_SETTING_CACHE objectForKey:NJ_TAB_RCMD_KEY] boolValue])

/// 标签-热门
#define NJ_TAB_HOT_KEY @"NJ_TAB_HOT_KEY"
/// 标签-热门的值
#define NJ_TAB_HOT_VALUE (![NJ_SETTING_CACHE containsObjectForKey:NJ_TAB_HOT_KEY] || \
[(NSNumber *)[NJ_SETTING_CACHE objectForKey:NJ_TAB_HOT_KEY] boolValue])

/// 标签-动画
#define NJ_TAB_BANGUMI_KEY @"NJ_TAB_BANGUMI_KEY"
/// 标签-动画的值
#define NJ_TAB_BANGUMI_VALUE (![NJ_SETTING_CACHE containsObjectForKey:NJ_TAB_BANGUMI_KEY] || \
[(NSNumber *)[NJ_SETTING_CACHE objectForKey:NJ_TAB_BANGUMI_KEY] boolValue])

/// 标签-影视
#define NJ_TAB_CINEMA_KEY @"NJ_TAB_CINEMA_KEY"
/// 标签-影视的值
#define NJ_TAB_CINEMA_VALUE (![NJ_SETTING_CACHE containsObjectForKey:NJ_TAB_CINEMA_KEY] || \
[(NSNumber *)[NJ_SETTING_CACHE objectForKey:NJ_TAB_CINEMA_KEY] boolValue])

/// --------------------- 设置页面 ---------------------

/// --------------------- 单例 ---------------------

// .h头文件中的单例宏
#define NJ_SINGLETON_H(name) \
+ (instancetype)shared##name;

// .m文件中的单例宏
#define NJ_SINGLETON_M(name) \
static id _instance; \
+ (instancetype)allocWithZone:(struct _NSZone *)zone { \
    static dispatch_once_t onceToken; \
    dispatch_once(&onceToken, ^{ \
        _instance = [super allocWithZone:zone]; \
    }); \
    return _instance; \
} \
+ (instancetype)shared##name { \
    static dispatch_once_t onceToken; \
    dispatch_once(&onceToken, ^{ \
        _instance = [[self alloc] init]; \
    }); \
    return _instance; \
} \
- (id)copyWithZone:(NSZone *)zone { \
    return _instance; \
} \
- (id)mutableCopyWithZone:(nullable NSZone *)zone { \
    return _instance; \
} \

/// --------------------- 单例 ---------------------

NS_ASSUME_NONNULL_END
