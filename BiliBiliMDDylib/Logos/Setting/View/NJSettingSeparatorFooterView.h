//
//  NJSettingSeparatorFooterView.h
//  BiliBiliTweak
//
//  Created by touchWorld on 2026/11/12.
//

#import <UIKit/UIKit.h>
#import "NJSettingSectionFooterViewModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface NJSettingSeparatorFooterView : UITableViewHeaderFooterView

- (void)bindViewModel:(NJSettingSectionFooterViewModel *)viewModel;

@end

NS_ASSUME_NONNULL_END
