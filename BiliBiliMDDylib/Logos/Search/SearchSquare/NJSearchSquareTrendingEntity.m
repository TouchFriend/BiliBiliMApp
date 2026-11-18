//
//  NJSearchSquareTrendingEntity.m
//  BiliBiliMDDylib
//
//  Created by touchWorld on 2026/7/18.
//

#import "NJSearchSquareTrendingEntity.h"
#import "NJCommonDefine.h"

@implementation NJSearchSquareTrendingEntity

- (NSString *)cardType {
    return @"trending";
}

- (NSDictionary *)handleData:(NSMutableDictionary *)data {
    if (NJ_SEARCH_RESULT_TRENDING_VALUE) {
        return data;
    }
    return nil;
}


@end
