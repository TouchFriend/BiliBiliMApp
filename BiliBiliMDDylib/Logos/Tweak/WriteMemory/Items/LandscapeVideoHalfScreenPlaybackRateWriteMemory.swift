//
//  LandscapeVideoHalfScreenPlaybackRateWriteMemory.swift
//  BiliBiliTweak
//
//  Created by touchWorld on 2026/12/7.
//

import Foundation

/// [横屏视频-半屏播放]的播放速度
public final class LandscapeVideoHalfScreenPlaybackRateWriteMemory: PlaybackRateWriteMemory {
    /*
     000000012043D6B0  30 2E 35 00 00 00 00 00  00 00 00 00 00 00 00 E3  0.5.............
     000000012043D6C0  30 2E 37 35 00 00 00 00  00 00 00 00 00 00 00 E4  0.75............
     000000012043D6D0  31 2E 30 00 00 00 00 00  00 00 00 00 00 00 00 E3  1.0.............
     000000012043D6E0  31 2E 32 35 00 00 00 00  00 00 00 00 00 00 00 E4  1.25............
     000000012043D6F0  31 2E 35 00 00 00 00 00  00 00 00 00 00 00 00 E3  1.5.............
     000000012043D700  32 2E 30 00 00 00 00 00  00 00 00 00 00 00 00 E3  2.0.............
     */
    public let addresses: [String: UInt] = [
        HookVersion.v_8_41_0.rawValue: 0x116E60390,
        HookVersion.v_8_76_0.rawValue: 0x11E6ACA98,
        HookVersion.v_8_89_0.rawValue: 0x12043D6B0,
    ]
    
    public let image: String? = nil
    
    public required init() {
        
    }
    
}
