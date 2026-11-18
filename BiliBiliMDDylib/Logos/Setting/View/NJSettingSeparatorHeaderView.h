//
//  NJSettingSeparatorHeaderView.h
//  BiliBiliTweak
//
//  Created by touchWorld on 2025/8/12.
//

#import <UIKit/UIKit.h>
#import "NJSettingSectionHeaderViewModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface NJSettingSeparatorHeaderView : UITableViewHeaderFooterView

/// 标题
@property (nonatomic, strong, readonly) UILabel *titleLabel;
/// 数据
@property (nonatomic, strong, readonly) NJSettingSectionHeaderViewModel *viewModel;

- (void)bindViewModel:(NJSettingSectionHeaderViewModel *)viewModel;

@end

NS_ASSUME_NONNULL_END
