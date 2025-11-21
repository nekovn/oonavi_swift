//
//  ContentView.swift
//  OoNavi
//
//  Created by gomoal on 2025/11/13.
//

import SwiftUI

struct ContentView: View {
    @State private var isLaunchActive = false

    var body: some View {
        ZStack {
            if isLaunchActive {
                LoginView()
            } else {
                LaunchView(isActive: $isLaunchActive)
            }
        }
    }
}

#Preview {
    ContentView()
}
