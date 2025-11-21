//
//  PanelRowView.swift
//  OoNavi
//
//  Created by gomoal on 2025/11/05.
//

import SwiftUI

struct PanelRowView: View {
    let icons: [LogoItem]
    let labelNumber: Int
    let spacing: CGFloat = 8

    var body: some View {
        ZStack(alignment: .topTrailing) {
            FlowRow(items: icons) { item in
                SmallIconView(item: item)
                    .padding(.vertical, 4)
                    .onTapGesture {
                        if let url = URL(string: item.url) {
                            UIApplication.shared.open(url)
                        }
                    }
            }
            .padding(.leading, 2)

            Text("\(labelNumber)")
                .font(.customfont(.medium, fontSize: 12))
                .frame(width: 20, height: 20)
                .background(
                    RoundedRectangle(cornerRadius: 6)
                        .fill(Color(UIColor.systemGray6))
                )
                .offset(x: -2, y: -2)
        }
    }
}
