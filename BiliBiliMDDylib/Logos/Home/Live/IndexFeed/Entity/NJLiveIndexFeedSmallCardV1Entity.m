//
//  NJLiveIndexFeedSmallCardV1Entity.m
//  BiliBiliMDDylib
//
//  Created by touchWorld on 2026/6/13.
//

#import "NJLiveIndexFeedSmallCardV1Entity.h"

@implementation NJLiveIndexFeedSmallCardV1Entity

- (NSString *)cardType {
    return @"small_card_v1";
}

- (NSDictionary *)handleData:(NSMutableDictionary *)data {
    // 直播带货
    if ([data[@"card_data"][@"small_card_v1"][@"broadcast_type"] integerValue] == 1) {
        return nil;
    }
    // 运营添加的广告，比如仰望汽车直播
    if ([data[@"card_data"][@"small_card_v1"][@"jumpfrom_extend"] integerValue] == 2) {
        return nil;
    }
    return data;
}

@end
