//
//  NJMinePipeline.h
//  BiliBiliMDDylib
//
//  Created by touchWorld on 2026/8/20.
//

#import "NJPipeline.h"

NS_ASSUME_NONNULL_BEGIN

@interface NJMinePipeline : NJPipeline

/// 处理数据
/// - Parameter tabData: 要处理的数据
/// @return 处理后的数据
- (NSDictionary *)handleData:(NSDictionary *)data;

@end

NS_ASSUME_NONNULL_END
