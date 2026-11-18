//
//  NJSettingSectionHeaderViewModel.h
//  BiliBiliTweak
//
//  Created by touchWorld on 2026/11/11.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface NJSettingSectionHeaderViewModel : NSObject

/// 标题
@property (nonatomic, copy) NSString *title;
/// 是否隐藏标题
@property (nonatomic, assign) BOOL hideTitle;
/// 高度
@property (nonatomic, assign) CGFloat height;




@end

NS_ASSUME_NONNULL_END
