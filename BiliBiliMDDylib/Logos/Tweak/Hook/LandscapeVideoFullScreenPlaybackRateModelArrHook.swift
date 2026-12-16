//
//  LandscapeVideoFullScreenPlaybackRateModelArrHook.swift
//  BiliBiliTweak
//
//  Created by touchWorld on 2026/12/3.
//

import Foundation

/// [横屏视频-全屏播放]的播放速度数组
public final class LandscapeVideoFullScreenPlaybackRateModelArrHook: HookByAddress {
    
    public typealias T = @convention(c) () -> Int64
    
    public let addresses: [String: UInt] = [
        HookVersion.v_8_41_0.rawValue: 0x10D82E870,     // __int64 sub_10D82E870()
        HookVersion.v_8_76_0.rawValue: 0x10481EDA4,     // __int64 sub_10481EDA4()
        HookVersion.v_8_89_0.rawValue: 0x104AC5A98,     // __int64 sub_104AC5A98()
    ]

    public let image: String? = nil
    
    public let replace: T = { 
        let origPtr = orig()
        let origArr = unsafeBitCast(origPtr, to: [AnyObject].self)
//        FieldTool.printField(subject: origArr[0])
//        FieldTool.modifyField(object: origArr[0], fieldName: "value", newValue: 4.0)
//        FieldTool.modifyField(object: origArr[0], fieldName: "text", newValue: "4.0")
//        FieldTool.printField(subject: origArr[0])

        let tool = ChangePlaybackRateTool()
        let _ = tool.changePlaybackRate(with: origArr)
        let retPtr = unsafeBitCast(origArr, to: Int64.self)
        return retPtr
    }
    
    public required init() {
        
    }
    
    
}
