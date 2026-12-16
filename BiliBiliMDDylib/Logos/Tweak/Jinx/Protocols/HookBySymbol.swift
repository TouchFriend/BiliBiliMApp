//
//  HookBySymbol.swift
//  NJHookSwiftProjectPlus
//
//  Created by touchWorld on 2026/9/7.
//

import Foundation
import CydiaSubstrate

/// 通过内存地址进行hook
public protocol HookBySymbol: Hookable {
    associatedtype T
    
    /// 符号名称
    var name: String { get }
    /// 模块。如果为空，就是应用模块
    var image: String? { get }
    /// 替换的实现
    var replace: T { get }
    
    init()
}

public extension HookBySymbol {
    private static var uuid: Int {
        Storage.getUUID(for: ObjectIdentifier(Self.self))
    }
    
    private static var _orig: UnsafeMutableRawPointer? {
        get { Storage.getOrigRaw(for: Self.uuid) }
        set { Storage.setOrigRaw(newValue, for: Self.uuid) }
    }
    
    static var orig: T {
        return unsafeBitCast(_orig, to: T.self)
    }
    
    @discardableResult
    func hook() -> Bool {
        var ret: Bool = true
        let replacePtr: UnsafeMutableRawPointer = unsafeBitCast(replace, to: UnsafeMutableRawPointer.self)
                
        withUnsafeMutablePointer(to: &Self._orig) { origPtr in
            ret = SubstrateBySymbol.hook(image: nil,
                                         name: name,
                                         with: replacePtr,
                                         orig: origPtr)
        }
        
        return ret
    }
}

