//
//  DropdownMenu.swift
//  FundInvestment
//
//  Created by Leo on 2026/3/12.
//

import SwiftUI

struct DropdownMenu: View {
    let options: [FundModel]
    let placeholder: String
    @Binding var selection: FundModel?
    var width: CGFloat? = nil
    var disabled: Bool = false

    var body: some View {
        Menu {
            ForEach(options, id: \.fundID) { option in
                Button {
                    selection = option
                } label: {
                    // 在 Menu 內部，建議直接使用文字和圖標
                    // 系統會自動處理右側的 checkmark 顯示
                    Text(option.fundName)
                    if option.fundID == selection?.fundID {
                        Image(systemName: "checkmark")
                    }
                }
            }
        } label: {
            // 這是觸發選單的按鈕外觀
            HStack {
                Text(selection?.fundName ?? placeholder)
                    .foregroundColor(selection == nil ? .secondary : .primary)
                
                Spacer()
                
                Image(systemName: "chevron.up.chevron.down") // 典型的下拉圖標
                    .font(.caption)
                    .foregroundColor(.gray)
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 10)
            .frame(width: width)
            .background(
                RoundedRectangle(cornerRadius: 8)
                    .stroke(Color.gray.opacity(0.3), lineWidth: 1)
            )
            // 增加此屬性可確保點擊背景也能觸發
            .contentShape(Rectangle())
        }
        .disabled(disabled)
    }
}

struct CustomDropdownMenu: View {
    let options: [FundModel]
    let placeholder: String
    @Binding var selection: FundModel?
    
    var width: CGFloat? = nil
    var disabled: Bool = false
    var maxHeight: CGFloat = 200 // 給予預設高度避免清單過長

    @State private var isExpanded = false

    var body: some View {
        dropdownButton
            .background(
                // 1. 全螢幕透明層：當展開時，點擊按鈕以外的地方會收起
                Group {
                    if isExpanded {
                        Color.black.opacity(0.001)
                           // .getScreenSize() // 擴展到全螢幕
                            .onTapGesture { closeDropdown() }
                    }
                }
            )
            .overlay(
                // 2. 懸浮選單：使用 overlay 就不會佔用/擠壓原本的佈局空間
                VStack {
                    if isExpanded {
                        dropdownList
                            .offset(y: 45) // 將選單偏移到按鈕下方 (根據按鈕高度調整)
                            .transition(.move(edge: .top).combined(with: .opacity))
                    }
                },
                alignment: .top
            )
            // 3. 確保 zIndex 在展開時最高，才不會被下方的 UI 遮擋
            .zIndex(isExpanded ? 100 : 1)
    }

    private var dropdownButton: some View {
        Button(action: toggleDropdown) {
            HStack {
                Text(selection?.fundName ?? placeholder)
                    .foregroundColor(selection == nil ? .secondary : .primary)
                Spacer()
                Image(systemName: isExpanded ? "chevron.up" : "chevron.down")
                    .font(.caption)
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 10)
            .frame(width: width)
            .background(Color.white) // 確保按鈕有背景色，才不會透過去
            .cornerRadius(8)
            .overlay(
                RoundedRectangle(cornerRadius: 8)
                    .stroke(Color.gray.opacity(0.3), lineWidth: 1)
            )
        }
        .disabled(disabled)
    }

    private var dropdownList: some View {
        ScrollView {
            VStack(spacing: 0) {
                ForEach(options) { option in
                    OptionRow(
                        option: option,
                        isSelected: selection == option,
                        onSelect: { selectOption(option) }
                    )
                }
            }
        }
        .frame(width: width, height: maxHeight)
        .background(Color.white)
        .cornerRadius(8)
        .shadow(color: Color.black.opacity(0.15), radius: 8, x: 0, y: 4)
        .overlay(
            RoundedRectangle(cornerRadius: 8)
                .stroke(Color.gray.opacity(0.2), lineWidth: 1)
        )
    }

    // MARK: - Helpers
    private func toggleDropdown() {
        if !disabled {
            withAnimation(.spring(response: 0.3, dampingFraction: 0.7)) {
                isExpanded.toggle()
            }
        }
    }

    private func closeDropdown() {
        withAnimation(.easeInOut(duration: 0.2)) {
            isExpanded = false
        }
    }

    private func selectOption(_ option: FundModel) {
        selection = option
        closeDropdown()
    }
}

// MARK: - 輔助視圖與擴充
struct OptionRow: View {
    let option: FundModel
    let isSelected: Bool
    let onSelect: () -> Void

    var body: some View {
        Button(action: onSelect) {
            HStack {
                Text(option.fundName)
                    .foregroundColor(.primary)
                Spacer()
                if isSelected {
                    Image(systemName: "checkmark")
                        .foregroundColor(.blue)
                        .font(.caption)
                }
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 12)
            .background(isSelected ? Color.blue.opacity(0.05) : Color.clear)
        }
        Divider().padding(.horizontal, 8)
    }
}


