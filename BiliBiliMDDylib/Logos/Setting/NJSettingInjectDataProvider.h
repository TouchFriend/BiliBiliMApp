//
//  NJSettingInjectDataProvider.h
//  BiliBiliTweak
//
//  Created by touchWorld on 2025/8/13.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN
@class NJSettingSkullViewModel, NJInlineSettingModel, NJSettingSectionViewModel;

@interface NJSettingInjectDataProvider : NSObject

/// 设置数据
- (NSArray<NJSettingSectionViewModel *> *)settingDatas;

/// 关注的版块数据
- (NSArray<NJInlineSettingModel *> *)followTabs;

@end

NS_ASSUME_NONNULL_END
