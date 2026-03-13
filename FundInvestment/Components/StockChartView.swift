//
//  FundCharts.swift
//  FundInvestment
//
//  Created by Leo on 2026/3/12.
//

import SwiftUI
import Charts
import Combine


struct StockChartView: View {
    @State private var rawSelectedDate: Date? = nil
    //@Binding var showNavEntries: [FundNAV]?
   // let data = generateData()
    var data:[ValuePoint] = []
    var showNavEntries: [FundNAV]?
    // 找出選中的數據點
    var selectedPoint: ValuePoint? {
        guard let rawSelectedDate else { return nil }
        return data.min(by: { abs($0.date.timeIntervalSince(rawSelectedDate)) < abs($1.date.timeIntervalSince(rawSelectedDate)) })
    }
    
    var maxValue: Double {
        (data.map { $0.value }.max() ?? 0) + 1
    }

    var minValue: Double {
        (data.map { $0.value }.min() ?? 0) - 1
    }
    
    var minDate: Date {
        data.map { $0.date }.min() ?? Date()
    }
    
    init (showNavEntries: [FundNAV]?) {
        self.showNavEntries = showNavEntries
        data = generateData(showNavEntries: self.showNavEntries ?? [])
    }
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Chart {
                // 1. 主要折線
                ForEach(data) { point in
                    LineMark(
                        x: .value("日期", point.date),
                        y: .value("淨值", point.value)
                    )
                    .foregroundStyle(Color.blue)
                    .lineStyle(
                        StrokeStyle(
                            lineWidth: 3,
                            lineCap: .round,
                            lineJoin: .round
                        )
                    )
                    .interpolationMethod(.catmullRom)
                }

                // 2. 選取時的指示線與點
                if let selectedPoint {
                    RuleMark(x: .value("Selected", selectedPoint.date))
                        .foregroundStyle(Color.gray.opacity(0.3))
                        .offset(y: 0)
                    
                    PointMark(
                        x: .value("Selected", selectedPoint.date),
                        y: .value("Value", selectedPoint.value)
                    )
                    .foregroundStyle(.blue)
                    .symbolSize(60)
                    // 3. 提示框 (Tooltip)
                    .annotation(position: .trailing, spacing: 10) {
                        TooltipView(point: selectedPoint)
                    }
                }
            }
            // 設定 Y 軸範圍與格式
            .chartYScale(domain: minValue...maxValue)
            .chartXSelection(value: $rawSelectedDate)
            .chartXAxis {
                AxisMarks(values: .stride(by: .day, count: 15)) { value in
                    // 判斷是否為第一條線 (索引為 0)
                    let isFirstLine = value.index == 0
                    
                    AxisGridLine(
                        stroke: StrokeStyle(lineWidth: 1, dash: isFirstLine ? [] : [4])
                    )
                    .foregroundStyle(.gray.opacity(0.4))

                    AxisValueLabel(
                        format: .dateTime
                            .month(.twoDigits)
                            .day(.twoDigits)
                    )
                }
            }
            .chartYAxis {
                
                AxisMarks(
                    position: .leading,
                    values: [minValue, (minValue+maxValue)/2, maxValue]
                ) { value in
                    // 透過條件判斷：如果數值等於最小值，就用實線，否則用虛線
                    let isFirstLine = value.as(Double.self) == minValue
                    
                    AxisGridLine(
                        stroke: StrokeStyle(
                            lineWidth: 1,
                            dash: isFirstLine ? [] : [4] // dash 為空陣列即為實線
                        )
                    )
                    .foregroundStyle(.gray.opacity(0.4))

                    AxisValueLabel()
                }
            }
            .frame(height: 280)
            .padding(.horizontal, 30)
        }
    }
}

// 自定義提示框組件
struct TooltipView: View {
    let point: ValuePoint
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(point.date, format: .dateTime.month(.twoDigits).day(.twoDigits))
                .font(.system(size: 16, weight: .bold))
                .foregroundColor(.black)
            
            Text("淨值：NT$ \(String(format: "%.2f", point.value))")
                .font(.system(size: 14))
                .foregroundColor(.blue)
        }
        .padding(12)
        .background(
            RoundedRectangle(cornerRadius: 8)
                .fill(.white)
                .shadow(color: .gray.opacity(0.2), radius: 4)
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(Color.blue, lineWidth: 1)
                )
        )
    }
}

struct ValuePoint: Identifiable {
    let id = UUID()
    let date: Date
    let value: Double
}

// 模擬數據生成
func generateData() -> [ValuePoint] {
    let calendar = Calendar.current
    var points: [ValuePoint] = []
    let startDate = calendar.date(from: DateComponents(year: 2025, month: 12, day: 12))!
    
    for i in 0..<80 {
        let date = calendar.date(byAdding: .day, value: i, to: startDate)!
        // 模擬圖中的劇烈波動
        let randomValue = Double.random(in: 18.0...23.0) + sin(Double(i) * 0.5) * 2
        points.append(ValuePoint(date: date, value: randomValue))
    }
    return points
}

func generateData(showNavEntries: [FundNAV]) -> [ValuePoint] {
    var points: [ValuePoint] = []
    
    for entry in showNavEntries {
        points.append(ValuePoint(date: entry.navDate, value: entry.nav))
    }
 
    //print(points.count)
    return points
}
