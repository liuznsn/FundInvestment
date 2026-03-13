//
//  FundPortfolio.swift
//  FundInvestment
//
//  Created by Leo on 2026/3/13.
//

import SwiftUI
import SwiftData
import Combine

struct FundPortfolioView: View {
    @Binding var selection: FundModel?

    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
        
            // 資訊卡片區
            FundInfoCard(selection: $selection)
                            .padding(.horizontal)
            
            Spacer()
        }
        .padding(.top)
        
    }
}

struct FundInfoCard: View {
    @Binding var selection: FundModel?
   // let fund: Fund
    
    var body: some View {
        VStack(spacing: 20) {
            HStack(alignment: .top) {
                VStack(alignment: .leading, spacing: 20) {
                                    // 修正屬性名稱並處理 Optional 與型別轉換
                                    InfoRow(icon: "doc.text", color: .blue, title: "基金代碼", value: selection?.fundID ?? "--")
                                    InfoRow(icon: "dollarsign.circle", color: .purple, title: "基金類型", value: selection?.paramVal ?? "--")
                                    InfoRow(icon: "building.2", color: .blue, title: "管理公司", value: selection?.companyName ?? "--")
                                }
                                Spacer()
                                VStack(alignment: .leading, spacing: 20) {
                                    // Double 轉 String 顯示
                                    InfoRow(icon: "chart.line.uptrend.xyaxis", color: .green, title: "最新淨值", value: String(format: "NT$ %.2f", selection?.nav ?? 0.0))
                                    InfoRow(icon: "calendar", color: .orange, title: "成立日期", value: selection?.setupDate.toFixedString() ?? "--")
                                }
            }
        }
        .padding(24)
        .background(Color(red: 0.96, green: 0.97, blue: 1.0))
        .cornerRadius(16)
    }
}

struct InfoRow: View {
    let icon: String; let color: Color; let title: String; let value: String
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon).foregroundColor(color).frame(width: 20)
            VStack(alignment: .leading) {
                Text(title).font(.caption).foregroundColor(.gray)
                Text(value).font(.system(size: 16, weight: .medium))
            }
        }
    }
}

extension Date {
    func toFixedString() -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy/MM/dd"
        formatter.locale = Locale(identifier: "en_US_POSIX") // Ensures fixed format
        return formatter.string(from: self)
    }
}
