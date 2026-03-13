//
//  FundSubscriptionCard.swift
//  FundInvestment
//
//  Created by Leo on 2026/3/13.
//

import SwiftUI
import SwiftData
import Combine

struct FundSubscriptionView: View {
    @FocusState private var isFocused: Bool
    @Binding var selection: FundModel?
    // 使用 @State 管理輸入的單位數
    @State private var unitString: String = ""
    
    // 計算屬性：將輸入轉換為 Double 並計算總金額
    var unit: Double {
        Double(unitString) ?? 0
    }
    
    var totalAmount: Double {
        unit * (selection?.nav ?? 0)
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Image(systemName: "dollarsign.circle.fill")
                    .foregroundColor(.green)
                Text("申購計算")
                    .font(.headline)
            }
            
            HStack(spacing: 16) {
                // 左側：改為可輸入的 TextField
                VStack(alignment: .leading) {
                    Text("申購單位數")
                        .font(.caption)
                        .foregroundColor(.gray)
                    
                    TextField("輸入單位數", text: $unitString)
                        .font(.title2)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(RoundedRectangle(cornerRadius: 8).stroke(Color.gray.opacity(0.2)))
                        .keyboardType(.decimalPad) // 限制輸入數字與小數點
                    
                    Text("每單位淨值: NT$ \(selection?.nav ?? 0, format: .number.precision(.fractionLength(2)))")
                        .font(.caption)
                        .foregroundColor(.gray)
                }
                
                // 右側：顯示動態計算結果
                VStack(alignment: .leading) {
                    Text("申購金額")
                        .font(.caption)
                        .foregroundColor(.gray)
                    
                    Text("NT$ \(totalAmount.formatted(.number.precision(.fractionLength(0...2)).grouping(.automatic)))")
                        .font(.title2)
                        .foregroundColor(.green)
                        .lineLimit(1)
                        .minimumScaleFactor(0.6) // 數字變長時自動縮小
                        .padding(.vertical, 16)
                        .padding(.horizontal, 4) // 減少 padding 給數字更多水平空間
                        .frame(maxWidth: .infinity)
                        .background(RoundedRectangle(cornerRadius: 8).stroke(Color.green.opacity(0.5)))
                    
                    Text("\(unit, format: .number.precision(.fractionLength(2))) 單位 × NT$ \(selection?.nav ?? 0, format: .number.precision(.fractionLength(2)))")
                        .font(.caption)
                        .foregroundColor(.gray)
                }
            }
            
            Button(action: { print("確認申購: \(totalAmount)") }) {
                Text("確認申購 NT$ \(totalAmount.formatted(.number.precision(.fractionLength(0...2)).grouping(.automatic)))")                 .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.green.opacity(0.8))
                    .cornerRadius(8)
            }
        }
        .padding()
        .background(Color.green.opacity(0.05))
        .cornerRadius(16)
        .padding()
    }
}
