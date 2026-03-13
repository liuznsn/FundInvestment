//
//  FundService.swift
//  FundInvestment
//
//  Created by Leo on 2026/3/13.
//

import Foundation
import SwiftData
import CryptoKit

/// 負責處理基金資料同步的 Actor，確保資料庫操作在背景執行且安全
@ModelActor
actor FundService {
    
    /// 從 API 獲取 NAV (淨值) 資料並更新 SwiftData 資料庫
    func fetchAndStoreNAV() async {
        let url = URL(string: "https://f66d0ed1-fcb0-4c05-b5d2-e5b0a8159477.mock.pstmn.io/api/fund/nav")!
        
        do {
            // 1. 取得 API 資料
            let (data, _) = try await URLSession.shared.data(from: url)
            
            // 2. 計算 SHA256 Hash，用於比對資料是否變更，避免重複寫入
            let hash = SHA256.hash(data: data).compactMap { String(format: "%02x", $0) }.joined()
            
            // 3. 設定解碼策略
            let decoder = JSONDecoder()
            let formatter = DateFormatter()
            formatter.dateFormat = "MM/dd/yyyy"
            decoder.dateDecodingStrategy = .formatted(formatter)
            
            let decodedFunds = try decoder.decode([FundNAV].self, from: data)
            print("decodedFunds count:\(decodedFunds.count)")
            
            // 4. 比對 Hash，若與上次相同則提早結束，節省效能
            if hash == UserDefaults.standard.string(forKey: "last_fund_hash") { return }
            
            // 5. 更新資料庫：先刪除舊資料，再寫入新資料
            try modelContext.delete(model: FundNAV.self)
            for fund in decodedFunds { modelContext.insert(fund) }
            try modelContext.save()
            
            // 6. 更新 Hash 記錄
            UserDefaults.standard.set(hash, forKey: "last_fund_hash")
            
        } catch {
            print("NAV 同步失敗: \(error)")
        }
    }
    
    /// 從 API 獲取基金詳細資訊並寫入資料庫
    func updateFundInfo() async {
        guard let url = URL(string: "https://f66d0ed1-fcb0-4c05-b5d2-e5b0a8159477.mock.pstmn.io/api/fund/info") else { return }
        
        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            
            let decoder = JSONDecoder()
            let formatter = DateFormatter()
            formatter.dateFormat = "MM/dd/yyyy"
            decoder.dateDecodingStrategy = .formatted(formatter)
            
            let fetchedFunds = try decoder.decode([FundModel].self, from: data)
            print("fetchedFunds count:\(fetchedFunds.count)")
            
            // 將新資訊寫入模型上下文
            for fund in fetchedFunds {
                modelContext.insert(fund)
            }
            try modelContext.save()
            
        } catch {
            print("基金資訊請求失敗: \(error)")
        }
    }
}
