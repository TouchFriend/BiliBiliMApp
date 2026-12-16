//
//  ChangePlaybackRateTool.swift
//  BiliBiliTweak
//
//  Created by touchWorld on 2026/12/4.
//

import Foundation

/// 已经更改播放速度标志，看是否有三倍速
private let changePlaybackRateFlag: Double = 3.0

@objc(NJChangePlaybackRateTool)
final class ChangePlaybackRateTool: NSObject {

    // MARK: - Properties

    /// 播放速度
    private let playbackRates: [String]

    // MARK: - Life Cycle

    override init() {
        self.playbackRates = Self.newPlaybackRates()
    }

    // MARK: - Public Methods

    
    /// 获取新的播放速度数组
    /// - Returns: 新的播放速度数组
    static func newPlaybackRates() -> [String] {
        [
            "0.5",
            "1.0",
            "1.25",
            "1.5",
            "2.0",
            "3.0"
        ]
    }
    
    /// 获取原始播放速度
    /// - Returns: 原始播放速度
    @objc static func origPlaybackRates() -> [String] {
        [
            "0.5",
            "0.75",
            "1.0",
            "1.25",
            "1.5",
            "2.0"
        ]
    }

    /// 修改播放速度
    /// - Parameter rateArray: 旧的播放速度模型数组
    /// - Returns: 修改后的播放速度模型数组
    func changePlaybackRate<T>(
        with rateArray: [T]
    ) -> [T] where T: AnyObject {

        guard shouldChange(rateArray) else {
            return rateArray
        }

        let count = min(rateArray.count, playbackRates.count)

        for index in 0..<count {
            let rateModel = rateArray[index]
            let newRate = playbackRates[index]
            
            FieldTool.modifyField(object: rateModel, fieldName: "value", newValue: Double(newRate) ?? 0)
            FieldTool.modifyField(object: rateModel, fieldName: "text", newValue: newRate)
        }

        return rateArray
    }

    /// 兼容的系统版本
    @objc static func compatibleSystemVersions() -> [String] {
        HookVersion.allCases.map({ $0.rawValue })
    }

    /// 是否兼容当前系统版本
    @objc static func compatibleCurrentSystemVersion() -> Bool {
        let appVersion = appVersion()

        return compatibleSystemVersions().contains(appVersion)
    }
    
    static func appVersion() -> String {
        return Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? ""
    }

    // MARK: - Private Methods

    /// 是否需要更改速度
    /// - Parameter rateArray: 旧的速度模型数组
    /// - Returns: 是否需要修改
    private func shouldChange<T>(
        _ rateArray: [T]
    ) -> Bool where T: AnyObject {

        for item in rateArray {
            
            guard let value = FieldTool.readField(subject: item, fieldName: "value") as? Double else {
                continue
            }

            if value == changePlaybackRateFlag {
                return false
            }
        }

        return true
    }
}
