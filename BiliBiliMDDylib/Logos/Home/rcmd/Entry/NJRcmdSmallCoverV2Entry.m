//
//  NJRcmdSmallCoverV2Entry.m
//  BiliBiliTweak
//
//  Created by touchWorld on 2025/7/4.
//

#import "NJRcmdSmallCoverV2Entry.h"
#import "NJCommonDefine.h"

@implementation NJRcmdSmallCoverV2Entry

- (NSString *)cardType {
    return @"small_cover_v2";
}

- (NSDictionary *)handleData:(NSMutableDictionary *)data {
    // 特殊活动
    if ([data[@"card_goto"] isEqualToString:@"special_s"]) {
        return nil;
    }
    
    // 图文
    if ([data[@"card_goto"] isEqualToString:@"picture"]) {
        return nil;
    }
    
    // 漫画
    if ([data[@"card_goto"] isEqualToString:@"comic"]) {
        return nil;
    }
    
    // 竖屏模式
    if (!NJ_VERTICAL_SCREEN_MODE_VALUE) {
        if ([data[@"uri"] hasPrefix:@"bilibili://story/"]) {
            data[@"uri"] = [data[@"uri"] stringByReplacingOccurrencesOfString:@"bilibili://story/"
                                                                                
                                                                   withString:@"bilibili://video/"];
        }
        // 去掉「竖屏」
        if ([data[@"rcmd_reason_style"][@"text"] containsString:@"竖屏"]) {
            NSString *text = data[@"rcmd_reason_style"][@"text"];

            // 1. 按 | 分割
            NSArray *parts = [text componentsSeparatedByString:@"|"];

            // 2. 过滤掉“竖屏”，顺便去掉首尾空格
            NSMutableArray *filtered = [NSMutableArray array];
            for (NSString *part in parts) {
                NSString *trim = [part stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceCharacterSet]];
                if (![trim isEqualToString:@"竖屏"] && trim.length > 0) {
                    [filtered addObject:trim];
                }
            }

            // 3. 重新拼接
            NSString *result = [filtered componentsJoinedByString:@" | "];
            data[@"rcmd_reason_style"][@"text"] = result;
        }
    }
    return data;
}

@end
