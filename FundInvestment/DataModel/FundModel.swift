//
//  FundModel.swift
//  FundInvestment
//
//  Created by Leo on 2026/3/12.
//

import Foundation
import SwiftData

@Model
final class FundModel: Codable {
    // 使用 @Attribute(.unique) 確保 fundID 不會重複存入，達到自動更新的效果
    @Attribute(.unique) var fundID: String
    var fundName: String
    var nav: Double
    var setupDate: Date
    var companyName: String
    var paramVal: String

    // 定義 Codable 的 Key (對應 JSON 欄位)
    enum CodingKeys: String, CodingKey {
        case fundID, fundName, nav, setupDate, companyName, paramVal
    }

    // 實作解碼器
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.fundID = try container.decode(String.self, forKey: .fundID)
        self.fundName = try container.decode(String.self, forKey: .fundName)
        self.nav = try container.decode(Double.self, forKey: .nav)
        self.setupDate = try container.decode(Date.self, forKey: .setupDate)
        self.companyName = try container.decode(String.self, forKey: .companyName)
        self.paramVal = try container.decode(String.self, forKey: .paramVal)
    }

    // 實作編碼器
    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(fundID, forKey: .fundID)
        try container.encode(fundName, forKey: .fundName)
        try container.encode(nav, forKey: .nav)
        try container.encode(setupDate, forKey: .setupDate)
        try container.encode(companyName, forKey: .companyName)
        try container.encode(paramVal, forKey: .paramVal)
    }
    
    // 一般初始化（用於手動建立）
    init(fundID: String, fundName: String, nav: Double, setupDate: Date, companyName: String, paramVal: String) {
        self.fundID = fundID
        self.fundName = fundName
        self.nav = nav
        self.setupDate = setupDate
        self.companyName = companyName
        self.paramVal = paramVal
    }
}
