//
//  NJMineModularVipSectionStage.m
//  BiliBiliMDDylib
//
//  Created by touchWorld on 2026/8/20.
//

#import "NJMineModularVipSectionStage.h"

@implementation NJMineModularVipSectionStage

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
    if (data[@"modular_vip_section"] == [NSNull null]) {
        return [data copy];
    }
    if (data[@"modular_vip_section"][@"title"][@"text"]) {
        data[@"modular_vip_section"][@"title"][@"text"] = @"我的会员";
    }
    if (data[@"modular_vip_section"][@"subtitle"][@"text"]) {
        data[@"modular_vip_section"][@"subtitle"][@"text"] = @"更多独家内容";
    }
    return [data copy];
}

@end
