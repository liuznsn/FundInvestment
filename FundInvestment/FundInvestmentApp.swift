//
//  FundInvestmentApp.swift
//  FundInvestment
//
//  Created by Leo on 2026/3/12.
//

import SwiftUI
import SwiftData

@main
struct FundInvestmentApp: App {
    var body: some Scene {
        WindowGroup {
           // ContentView()
            FundContentView()
        }
        .modelContainer(for: [FundModel.self, FundNAV.self])
       
        
    }
}
