//
//  VerticalVideoFullScreenPlaybackVerticalModePlaybackRateWriteMemory.swift
//  BiliBiliTweak
//
//  Created by touchWorld on 2026/12/7.
//

import Foundation

/// [竖屏视频-全屏播放-用竖屏模式播放]的播放速度
public final class VerticalVideoFullScreenPlaybackVerticalModePlaybackRateWriteMemory: PlaybackRateWriteMemory {
    
    /*
     0000000120459CB0  30 2E 35 00 00 00 00 00  00 00 00 00 00 00 00 E3  0.5.............
     0000000120459CC0  30 2E 37 35 00 00 00 00  00 00 00 00 00 00 00 E4  0.75............
     0000000120459CD0  31 2E 30 00 00 00 00 00  00 00 00 00 00 00 00 E3  1.0.............
     0000000120459CE0  31 2E 32 35 00 00 00 00  00 00 00 00 00 00 00 E4  1.25............
     0000000120459CF0  31 2E 35 00 00 00 00 00  00 00 00 00 00 00 00 E3  1.5.............
     0000000120459D00  32 2E 30 00 00 00 00 00  00 00 00 00 00 00 00 E3  2.0.............
     */
    public let addresses: [String: UInt] = [
        HookVersion.v_8_41_0.rawValue: 0x116E789A0,
        HookVersion.v_8_76_0.rawValue: 0x11E65FA00,
        HookVersion.v_8_89_0.rawValue: 0x120459CB0,
    ]
    
    public let image: String? = nil
    
    public required init() {
        
    }
    
}
