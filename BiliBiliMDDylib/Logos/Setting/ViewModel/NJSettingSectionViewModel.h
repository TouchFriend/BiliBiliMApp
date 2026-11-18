//
//  NJSettingSectionViewModel.h
//  BiliBiliTweak
//
//  Created by touchWorld on 2026/11/11.
//

#import <Foundation/Foundation.h>
#import "NJSettingSectionHeaderViewModel.h"
#import "NJSettingSkullViewModel.h"
#import "NJSettingSectionFooterViewModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface NJSettingSectionViewModel : NSObject

/// 头部数据
@property (nonatomic, strong) NJSettingSectionHeaderViewModel *headerViewModel;
/// cell数据
@property (nonatomic, strong) NSArray<NJSettingSkullViewModel *> *cellViewModels;
/// 尾部数据
@property (nonatomic, strong) NJSettingSectionFooterViewModel *footerViewModel;


@end

NS_ASSUME_NONNULL_END
