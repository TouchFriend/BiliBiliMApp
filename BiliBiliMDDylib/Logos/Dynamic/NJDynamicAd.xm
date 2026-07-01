// 动态广告

/*
 BAPIAppDynamicV2DynAllReply：请求动态列表响应model
    BAPIAppDynamicV2DynamicList：动态列表信息
        BAPIAppDynamicV2DynamicItem: 卡片信息
 
 BAPIAppDynamicV2DynamicItem: 卡片信息
    BAPIAppDynamicV2Module：模块信息
        BAPIAppDynamicV2ModuleAuthor：作者信息
        BAPIAppDynamicV2ModuleOpusSummary：作品摘要
        BAPIAppDynamicV2ModuleAdditional：额外模块，比如UP主的推荐。 moduleType:8
        BAPIAppDynamicV2ModuleDynamic: 转发的动态信息。moduleType:4
        BAPIAppDynamicV2ModuleBanner: banner模块，比如你可能感兴趣的UP主。moduleType:15
 
    BAPIAppDynamicV2Extend：扩展信息
        BAPIAppDynamicV2RepostExtraInfo: 转发额外信息
 
// **************** 模块信息 ****************
 
 BAPIAppDynamicV2ModuleAdditional：额外模块
    BAPIAppDynamicV2AdditionalPGC：
    BAPIAppDynamicV2AdditionGoods：商品, type:2
    BAPIAppDynamicV2AdditionVote：投票
    BAPIAppDynamicV2AdditionCommon：通用类型，比如相关游戏。type:4
    BAPIAppDynamicV2AdditionEsport：电子竞技
 
 BAPIAppDynamicV2ModuleDynamic: 转发的动态信息
    BAPIAppDynamicV2MdlDynForward：动态信息
 
 
 BAPIAppDynamicV2AdditionCommon: 通用类型，比如相关游戏
    相关游戏: type: "8", card_type: "game"
 
 BAPIAppDynamicV2ModuleBanner: banner模块
    BAPIAppDynamicV2ModuleBannerUser: 你可能感兴趣的UP主
 
 // **************** 模块信息 ****************

 // **************** 扩展信息 ****************

 BAPIAppDynamicV2RepostExtraInfo: 转发额外信息
    adcmId: 广告id
 
 // **************** 扩展信息 ****************

 
 
 */

#import <UIKit/UIKit.h>
#import "NJCommonDefine.h"
#import "NJSettingCache.h"

%group App

// 通用类型
@interface BAPIAppDynamicV2AdditionCommon : NSObject

@property (copy, nonatomic) NSString *type;
@property (copy, nonatomic) NSString *cardType;

/// 是否过滤
/// @return YES:过滤，NO：不过滤
- (BOOL)nj_isFilter;
/// 过滤类型
- (NSSet<NSNumber *> *)nj_filterTypes;

@end

%hook BAPIAppDynamicV2AdditionCommon

/// 是否过滤
/// @return YES:过滤，NO：不过滤
%new
- (BOOL)nj_isFilter {
    if ([[self nj_filterTypes] containsObject:@([self.type integerValue])]) {
        return YES;
    }
    return NO;
}

/// 过滤类型
%new
- (NSSet<NSNumber *> *)nj_filterTypes {
    NSSet *filterSet = objc_getAssociatedObject(self, @selector(nj_filterTypes));
    if (!filterSet) {
        NSArray *types = @[
            @(8),   // 相关游戏: type: "8", card_type: "game"
        ];
        filterSet = [NSSet setWithArray:types];
        objc_setAssociatedObject(self, @selector(nj_filterTypes), filterSet, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    }
    return filterSet;
}

%end

// 额外模块
@interface BAPIAppDynamicV2ModuleAdditional : NSObject

/// 类型
@property (nonatomic, assign) int type;
@property (retain, nonatomic) BAPIAppDynamicV2AdditionCommon *common;

/// 是否过滤
/// @return YES:过滤，NO：不过滤
- (BOOL)nj_isFilter;
/// 过滤类型
- (NSSet<NSNumber *> *)nj_filterTypes;

@end

%hook BAPIAppDynamicV2ModuleAdditional

/// 是否过滤
/// @return YES:过滤，NO：不过滤
%new
- (BOOL)nj_isFilter {
    if ([[self nj_filterTypes] containsObject:@(self.type)]) {
        return YES;
    }
    // 通用类型，比如相关游戏
    if (self.type == 4) {
        return [self.common nj_isFilter];
    }
    return NO;
}

/// 过滤类型
%new
- (NSSet<NSNumber *> *)nj_filterTypes {
    NSSet *filterSet = objc_getAssociatedObject(self, @selector(nj_filterTypes));
    if (!filterSet) {
        NSArray *types = @[
            @(2),   // additional_type_goods: 商品
        ];
        filterSet = [NSSet setWithArray:types];
        objc_setAssociatedObject(self, @selector(nj_filterTypes), filterSet, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    }
    return filterSet;
}

%end


// 转发
@interface BAPIAppDynamicV2MdlDynForward : NSObject

/// 动态信息
@property (nonatomic, strong) BAPIAppDynamicV2DynamicItem *item;

@end

// 转发的动态信息
@interface BAPIAppDynamicV2ModuleDynamic : NSObject

/// 类型
@property (nonatomic, assign) int type;
/// 转发动态
@property (retain, nonatomic) BAPIAppDynamicV2MdlDynForward *dynForward;

/// 是否过滤
/// @return YES:过滤，NO：不过滤
- (BOOL)nj_isFilter;

@end

%hook BAPIAppDynamicV2ModuleDynamic

/// 是否过滤
/// @return YES:过滤，NO：不过滤
%new
- (BOOL)nj_isFilter {
    // 4    mdl_dyn_forward: 转发动态
    if (self.type == 4) {
        id item = self.dynForward.item;
        return [item nj_isFilter];
    }
    return NO;
}

%end

// 模块信息
@interface BAPIAppDynamicV2Module : NSObject

/// 模块类型
@property (nonatomic, assign) int moduleType;
/// 转发模块
@property (nonatomic, strong) BAPIAppDynamicV2ModuleDynamic *moduleDynamic;
/// 附加模块
@property (nonatomic, strong) BAPIAppDynamicV2ModuleAdditional *moduleAdditional;

/// 是否过滤
/// @return YES:过滤，NO：不过滤
- (BOOL)nj_isFilter;

@end

%hook BAPIAppDynamicV2Module

/// 是否过滤
/// @return YES:过滤，NO：不过滤
%new
- (BOOL)nj_isFilter {
    // @(8),   module_additional: 额外模块，比如UP主的推荐、投票
    if (self.moduleType == 8) {
        return [self.moduleAdditional nj_isFilter];
    }
    // @(4),    module_dynamic: 转发的动态模块
    if (self.moduleType == 4) {
        return [self.moduleDynamic nj_isFilter];
    }
    // @(15),    module_banner: banner模块，比如你可能感兴趣的UP主
    if (self.moduleType == 15) {
        return YES;
    }
    return NO;
}

%end

/// 转发额外信息
@interface BAPIAppDynamicV2RepostExtraInfo : NSObject

/// 广告id
@property (copy, nonatomic) NSString *adcmId;

@end

/// 扩展信息
@interface BAPIAppDynamicV2Extend : NSObject

/// 转发额外信息
@property (retain, nonatomic) BAPIAppDynamicV2RepostExtraInfo *repostExtraInfo;
/// 是否有转发额外信息
@property (nonatomic) BOOL hasRepostExtraInfo;

@end

/// 卡片信息
@interface BAPIAppDynamicV2DynamicItem : NSObject

/// 模块数据
@property (retain, nonatomic) NSMutableArray *modulesArray;
/// 扩展信息
@property (retain, nonatomic) BAPIAppDynamicV2Extend *extend;


/// 是否过滤
/// @return YES:过滤，NO：不过滤
- (BOOL)nj_isFilter;

@end

%hook BAPIAppDynamicV2DynamicItem

/*
- (NSMutableArray *)modulesArray {
    NSMutableArray *origModulesArray = %orig;
    for (BAPIAppDynamicV2Module *item in origModulesArray) {
        NSLog(@"%@:moduleType:%d-moduleDynamicType:%d-moduleAdditionalType:%d-item：%@", nj_logPrefix, item.moduleType, item.moduleDynamic.type, item.moduleAdditional.type, item);
    }
    return origModulesArray;
}
*/

/// 是否过滤
/// @return YES:过滤，NO：不过滤
%new
- (BOOL)nj_isFilter {
    BOOL isFilter = NO;
    for (BAPIAppDynamicV2Module *item in self.modulesArray) {
        if ([item nj_isFilter]) {
            isFilter = YES;
            break;
        }
    }
    // 有转发额外信息，也就是有广告
    if (self.extend.hasRepostExtraInfo) {
        isFilter = YES;
    }
    return isFilter;
}

%end

@interface BAPIAppDynamicV2DynamicList : NSObject

/// 列表数据
@property (nonatomic, strong) NSMutableArray *listArray;

@end

%hook BAPIAppDynamicV2DynamicList

- (NSMutableArray *)listArray {
    NSMutableArray *origListArray = %orig;
    NSMutableArray *items = [NSMutableArray array];
    for (BAPIAppDynamicV2DynamicItem *item in origListArray) {
        if ([item nj_isFilter]) {
            continue;
        }
        [items addObject:item];
    }
    // 保存过滤后的数据
    [self setListArray:items];
    return items;
}

%end

@interface BAPIAppDynamicV2DynScreenTab : NSObject

/// 名称，比如all(全部)、video(视频)
@property (copy, nonatomic) NSString *name;
/// 是否是默认版块
@property (nonatomic) _Bool defaultTab;

@end

/// 动态版块信息
@interface BAPIAppDynamicV2DynTabReply : NSObject

@property (retain, nonatomic) NSMutableArray *dynTabArray;
@property (retain, nonatomic) NSMutableArray *screenTabArray;

@end

%hook BAPIAppDynamicV2DynTabReply

- (id)initWithData:(id)data extensionRegistry:(id)registry error:(id *)error {
    BAPIAppDynamicV2DynTabReply *ret = %orig;
    NSString *defaultName = [[NJSettingCache sharedInstance] followDefaultTab];
    BOOL isFind = NO;
    for (BAPIAppDynamicV2DynScreenTab *tab in ret.screenTabArray) {
        if ([tab.name isEqualToString:defaultName]) {
            isFind = YES;
            break;
        }
    }
    if (isFind) {
        for (BAPIAppDynamicV2DynScreenTab *tab in ret.screenTabArray) {
            tab.defaultTab = [tab.name isEqualToString:defaultName];
        }
    }
    return ret;
}

%end

%end

%ctor {
    if (NJ_MASTER_SWITCH_VALUE) {
        %init(App);
    }
}
