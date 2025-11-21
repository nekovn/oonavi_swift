//
//  BtnStyle.swift
//  Tasks
//
//  Created by gomoal on 2025/11/10.
//

import SwiftUI

struct LinkStyle: ButtonStyle {
    @Environment(\.colorScheme) var colorScheme
    
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.customfont(.medium, fontSize: 14))
            .padding(.horizontal, 4)
            .foregroundColor(Color.colorSystem(for: colorScheme))
            .opacity(configuration.isPressed ? 0.6 : 1.0)
    }
}
    
