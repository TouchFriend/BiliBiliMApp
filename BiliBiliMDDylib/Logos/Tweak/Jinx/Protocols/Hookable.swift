//
//  Hookable.swift
//  NJHookSwiftProjectPlus
//
//  Created by touchWorld on 2026/9/7.
//

import Foundation

public protocol Hookable {
    
    init()
    
    @discardableResult
    func hook() -> Bool
}
