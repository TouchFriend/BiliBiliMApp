//
//  GetMaxPlaybackRateHook.swift
//  BiliBiliTweak
//
//  Created by touchWorld on 2026/12/3.
//

import Foundation

// 视频最大播放速度
private let maxPlaybackRateValue = 4.0

/// 获取最大播放速度
public final class GetMaxPlaybackRateHook: HookByAddress {
    
    public typealias T = @convention(c) (_ a1: Int64) -> Double
    
    public let addresses: [String: UInt] = [
        HookVersion.v_8_41_0.rawValue: 0x10F10449C,     // double __fastcall sub_10F10449C(__int64 a1)
        HookVersion.v_8_76_0.rawValue: 0x114699400,     // double __fastcall sub_114699400(__int64 a1)
        HookVersion.v_8_89_0.rawValue: 0x114BC8038,     // double __fastcall sub_114BC8038(__int64 a1)
    ]

    public let image: String? = nil
    
    public let replace: T = { a1 in
        maxPlaybackRateValue
    }
    
    public required init() {
        
    }
    
    
}
