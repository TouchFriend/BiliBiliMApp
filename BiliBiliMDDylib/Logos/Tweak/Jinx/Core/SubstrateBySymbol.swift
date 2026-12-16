//
//  SubstrateBySymbol.swift
//  NJHookSwiftProjectPlus
//
//  Created by touchWorld on 2026/9/7.
//

import Foundation
import CydiaSubstrate

/// 通过符号进行hook
public final class SubstrateBySymbol {
    
    static func hook(image: MSImageRef?,
                     name: String,
                     with replace: UnsafeMutableRawPointer,
                     orig: UnsafeMutablePointer<UnsafeMutableRawPointer?>
    ) -> Bool {
        let realName = "_" + name
        guard let address: UnsafeMutableRawPointer = MSFindSymbol(image, realName)
        else {
            return false
        }
        
        return SubstrateByAddress.hook(address: address,
                                       with: replace,
                                       orig: orig)
    }
    
}
