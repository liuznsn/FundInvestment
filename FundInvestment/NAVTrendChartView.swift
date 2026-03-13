//
//  NAVTrendChart.swift
//  FundInvestment
//
//  Created by Leo on 2026/3/13.
//

import SwiftUI
import SwiftData
import Charts
import Combine


struct NAVTrendChartView: View {
    @Environment(\.modelContext) private var modelContext
    @Binding var selection: FundModel?
    
    var body: some View {
        VStack {
            HStack(spacing: 8) {
                Image(systemName: "chart.line.uptrend.xyaxis")
                    .foregroundColor(.blue)
                    .font(.title2)
                Text("近三個月淨值走勢")
                    .font(.headline)
                    .fontWeight(.bold)
            }.frame(maxWidth: .infinity, alignment: .leading)
            .padding(.horizontal)
            
            if let fund = selection{
                NAVTrendChartSubView(fundID: fund.fundID)
            } else {
                Text("請選擇一個基金")
            }
        }
    }
}

struct NAVTrendChartSubView: View {
    @Query private var navEntries: [FundNAV]
    @State private var showNavEntries: [FundNAV]?
        
    init(fundID: String) {
        
        // 在 init 中動態建立 Predicate
        let predicate = #Predicate<FundNAV> { entry in
            entry.fundID == fundID
        }
        // 初始化 Query
        _navEntries = Query(filter: predicate, sort: \.navDate, order: .reverse)
        
    }
    
    var body: some View {
        StockChartView(showNavEntries: navEntries)
    }
}
