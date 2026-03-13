//
//  Untitled.swift
//  FundInvestment
//
//  Created by Leo on 2026/3/12.
//

import Foundation
import SwiftData

@Model
class FundNAV: Codable {
    var fundID: String
    var navDate: Date
    var nav: Double
    
    // 初始化方法
    init(fundID: String, navDate: Date, nav: Double) {
        self.fundID = fundID
        self.navDate = navDate
        self.nav = nav
    }

    // MARK: - Codable 實作
    enum CodingKeys: String, CodingKey {
        case fundID
        case navDate
        case nav
    }

    required init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.fundID = try container.decode(String.self, forKey: .fundID)
        self.navDate = try container.decode(Date.self, forKey: .navDate)
        self.nav = try container.decode(Double.self, forKey: .nav)
    }

    func encode(to encoder: Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(fundID, forKey: .fundID)
        try container.encode(navDate, forKey: .navDate)
        try container.encode(nav, forKey: .nav)
    }
}
