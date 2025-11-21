//
//  TopBarView.swift
//  OoNavi
//
//  Created by gomoal on 2025/11/05.
//

import SwiftUI

struct HeaderMenuView: View {
    @Environment(\.colorScheme) var colorScheme
    
    let lists: [LogoItem]
    
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            
            HStack(spacing: 4) {
                ForEach(lists) { item in
                    SmallIconView(item: item)
                        .onTapGesture {
                            if let url = URL(string: item.url) {
                                UIApplication.shared.open(url)
                            }
                        }
                }
            }
            .padding(.leading, 4)
            .padding(.vertical, 4)
        }
        .background(Color.bgCard(for: colorScheme))
        .cornerRadius(8)
        .shadow(color: Color(hex: "282A2D").opacity(0.04), radius: 4, x: 0, y: 2)
        
    }
}
