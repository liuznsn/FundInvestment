//
//  ContentView.swift
//  FundInvestment
//
//  Created by Leo on 2026/3/12.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    
    @State private var selection: FundModel?
    
    var body: some View {
        NavigationView{
            ScrollView{
                VStack {
                    
                     Image(systemName: "globe")
                     .imageScale(.large)
                     .foregroundStyle(.tint)
                     Text("Hello, world!")
                     
                }
            }
        }.padding()
    }
}


#Preview {
    ContentView()
}
