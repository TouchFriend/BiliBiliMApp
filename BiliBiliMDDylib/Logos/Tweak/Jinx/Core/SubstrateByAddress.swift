//
//  SubstrateByAddress.swift
//  NJHookSwiftProjectPlus
//
//  Created by touchWorld on 2026/8/24.
//

import Foundation
import CydiaSubstrate

/// 通过内存地址进行hook
struct SubstrateByAddress {
    
    static func hook(address: UInt,
                     image: String,
                     with replace: UnsafeMutableRawPointer,
                     orig: UnsafeMutablePointer<UnsafeMutableRawPointer?>
                ) -> Bool {
        guard let slide = SlideManager.shared.slide(for: image) else {
            return false
        }
        let memoryAddress = address + UInt(slide)
        guard memoryAddress > 0,
              let addressPointer = UnsafeMutableRawPointer(bitPattern: memoryAddress) else {
            return false
        }
        
        return hook(address: addressPointer,
                    with: replace,
                    orig: orig)
    }
    
    static func hook(address: UnsafeMutableRawPointer,
                     with replace: UnsafeMutableRawPointer,
                     orig: UnsafeMutablePointer<UnsafeMutableRawPointer?>
    ) -> Bool {
        var tmpOrig: UnsafeMutableRawPointer? = nil
        
        MSHookFunction(address, replace, &tmpOrig)
        orig.initialize(to: tmpOrig)
        
        return true
    }
    
}
