//
//  NJStoryCartStage.m
//  BiliBiliMDDylib
//
//  Created by touchWorld on 2026/7/3.
//

#import "NJStoryCartStage.h"

@implementation NJStoryCartStage

- (nullable id)processInput:(nullable id)input error:(NSError *__autoreleasing  _Nullable * _Nullable)error {
    if (![input isKindOfClass:[NSDictionary class]]) {
        if (error) {
            *error = [NSError errorWithDomain:@"NJPipelineError"
                                         code:1001
                                     userInfo:@{
                                         NSLocalizedDescriptionKey:
                                             @"Invalid input type"
                                     }];
        }
        return nil;
    }
    
    NSMutableDictionary *data = [NSMutableDictionary dictionaryWithDictionary:(NSDictionary *)input];
    data[@"story_cart_icon"] = nil;
    return [data copy];
}

@end

