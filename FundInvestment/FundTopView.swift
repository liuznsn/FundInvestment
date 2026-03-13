//
//  FundTopView.swift
//  FundInvestment
//
//  Created by Leo on 2026/3/13.
//

import SwiftUI
import SwiftData
import Combine

struct FundTopView: View {
    
    @Environment(\.modelContext) private var modelContext
    // 自動從資料庫抓取，並按名稱排序
    @Query(sort: \FundModel.fundName) var savedFunds: [FundModel]

    @State var selected: FundModel? = nil
    @Binding var selection: FundModel?
    
    
    var body: some View {
        
        // 下拉觸發區
        VStack(alignment: .leading, spacing: 8) {
            Text("選擇基金")
                .font(.subheadline)
                .foregroundColor(.gray)
            CustomDropdownMenu(
                options: savedFunds,
                placeholder: "選擇基金",
                selection: $selected,
                width: UIScreen.main.bounds.width - 40,
                maxHeight: 200
            )
           // .padding()
            
        }
        //監聽 selected 的變化，同步給 selection
        .onChange(of: selected) { _, newValue in
            selection = newValue
        }
        // 核心邏輯：當 savedFunds 載入或更新時觸發
        .onReceive(Just(savedFunds)) { funds in
            if selected == nil, let first = funds.first {
                selected = first
                selection = first
            }
        }
        .padding(.horizontal)
    }
    
}
