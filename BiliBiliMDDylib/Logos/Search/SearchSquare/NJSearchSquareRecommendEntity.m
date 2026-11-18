//
//  NJSearchSquareRecommendEntity.m
//  BiliBiliTweak
//
//  Created by touchWorld on 2025/7/12.
//

#import "NJSearchSquareRecommendEntity.h"
#import "NJCommonDefine.h"

@implementation NJSearchSquareRecommendEntity

- (NSString *)cardType {
    return @"recommend";
}

- (NSDictionary *)handleData:(NSMutableDictionary *)data {
    if (NJ_SEARCH_RESULT_RECOMMEND_VALUE) {
        return data;
    }
    return nil;
}

@end
