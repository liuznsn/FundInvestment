//
//  FundContentView.swift
//  FundInvestment
//
//  Created by Leo on 2026/3/13.
//

import SwiftUI
import SwiftData

struct FundContentView: View {
    @Environment(\.modelContext) private var modelContext
    @State private var isSyncing = true // 用來追蹤狀態
    @State private var selection: FundModel? //選擇的基金
    
    var body: some View {
            Group {
                if isSyncing {
                    Text("資料同步中...")
                } else {
                   // Text("同步完成！")
                    NavigationStack{
                        ScrollView{
                            VStack{
                                CustomHeaderView()
                                
                                FundTopView(selection: $selection).zIndex(100) //下拉選單
                                
                                FundPortfolioView(selection: $selection) //基金資料
                                
                                NAVTrendChartView(selection: $selection) //近三個月淨值走勢
                                
                                FundSubscriptionView(selection: $selection) //申購計算
                            }
                        }
                        .navigationTitle("") // 隱藏原生標題
                        .toolbar(.hidden, for: .navigationBar) // 隱藏原生導航欄
                    }
                    
                }
            }
            .task {
                let service = FundService(modelContainer: modelContext.container)
                            
                    await withTaskGroup(of: Void.self) { group in
                        group.addTask { await service.fetchAndStoreNAV() }
                        group.addTask { await service.updateFundInfo() }
                        await group.waitForAll()
                    }
                    isSyncing = false
             
            }
        }
}

struct CustomHeaderView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("台股基金申購平台")
                .font(.system(size: 28, weight: .bold))
                .foregroundColor(.white)
            
            Text("選擇您的投資標的")
                .font(.system(size: 16))
                .foregroundColor(.white.opacity(0.8))
        }
        .padding(20)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            LinearGradient(colors: [Color.blue, Color.purple], startPoint: .leading, endPoint: .trailing)
        )
        //.cornerRadius(16)
        //.padding(.horizontal)
    }
}
