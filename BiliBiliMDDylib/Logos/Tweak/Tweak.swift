//
//  Tweak.swift
//  NJHookSwiftProjectPlus
//
//  Created by touchWorld on 2026/8/24.
//

import Foundation

struct Tweak {
    
    static func ctor() {
        DLog("Tweak ctor")
        if !NJPluginInfo.isPlugin() {
            DLog("不是越狱环境，停止hook")
            return
        }
        
        HookCenter.shared.register(HookRegistry.types)
        WriteMemoryCenter.shared.register(WriteMemoryRegistry.types)
    }
}

@_cdecl("tweakEntry")
func tweakEntry() {
    Tweak.ctor()
}
