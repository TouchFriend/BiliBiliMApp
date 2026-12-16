//
//  SlideManager.swift
//  NJHookSwiftProjectPlus
//
//  Created by touchWorld on 2026/8/25.
//

import Foundation
import MachO

/// ASLR管理者
public final class SlideManager: @unchecked Sendable {
    
    public static let shared = SlideManager()
    
    private var cache = SafeDictionary<String, Int>()
    
    private init() {
        loadSlide()
    }
    
    private func loadSlide() {
        for i: UInt32 in 0..<_dyld_image_count() {
            guard let name = _dyld_get_image_name(i) else {
                continue
            }
            let imageName = String(cString: name)
            let slide = _dyld_get_image_vmaddr_slide(i)
//            DLog("imageName:\(imageName), slide:\(slide)")
            cache[imageName] = slide
        }
    }
    
    public func slide(for image: String) -> Int? {
        cache.read { dictionary in
            dictionary.first {
                $0.key.hasSuffix(image)
            }?.value
        }
    }
    
}
