//
//  HookByAddress.swift
//  NJHookSwiftProjectPlus
//
//  Created by touchWorld on 2026/8/24.
//

import Foundation

/// 通过内存地址进行hook
public protocol HookByAddress: Hookable {
    associatedtype T
    
    /// 需要hook的app版本对应的内存地址，比如["1.0": 0x0000000100004084]
    var addresses: [String: UInt] { get }
    /// 模块。如果为空，就是应用模块
    var image: String? { get }
    /// 替换的实现
    var replace: T { get }
    
    init()
}

public extension HookByAddress {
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
    
    private var executableName: String? {
        Bundle.main.infoDictionary?["CFBundleExecutable"] as? String
    }
    
    /// 当前版本的内存地址
    var address: UInt? {
        guard let appVersion = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String else { return nil }
        return addresses[appVersion]
    }
    
    /// 开始hook
    /// - Returns: hook结果。true: hook成功，false: hook失败
    @discardableResult
    func hook() -> Bool {
        guard let address else {
            return false
        }
        var ret: Bool = true
        let replacePtr: UnsafeMutableRawPointer = unsafeBitCast(replace, to: UnsafeMutableRawPointer.self)
        guard let executableName else {
            return false
        }
        // 如果为空，就是应用模块
        let targetImage = image != nil ? image! : executableName

        withUnsafeMutablePointer(to: &Self._orig) { origPtr in
            
            ret = SubstrateByAddress.hook(address: address,
                                          image: targetImage,
                                          with: replacePtr,
                                          orig: origPtr)
        }
        
        return ret
    }
}
