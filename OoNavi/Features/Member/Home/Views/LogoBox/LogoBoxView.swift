//
//  TopBarView.swift
//  OoNavi
//
//  Created by gomoal on 2025/11/05.
//

import SwiftUI

struct LogoBoxView: View {
    @Environment(\.colorScheme) var colorScheme
    
    let lists: [GroupLogo]
    
    var body: some View {
        ScrollView(.vertical, showsIndicators: true) { // 🔹 Scroll dọc
            VStack(spacing: 4) {
                ForEach(Array(lists.enumerated()), id: \.offset) { index, group in
                    PanelRowView(icons: group.logos, labelNumber: index + 1)
                        .padding(2)
                        .overlay(
                            Rectangle()
                                .fill(Color.gray.opacity(0.3))
                                .frame(height: 1)
                                .frame(maxHeight: .infinity, alignment: .bottom),
                            alignment: .bottom
                        )
                }
            }
            .padding(.vertical, 4)
        }
        .background(Color.bgCard(for: colorScheme))
        .cornerRadius(8)
        .shadow(color: Color(hex: "282A2D").opacity(0.04), radius: 4, x: 0, y: 2)
    }
}
