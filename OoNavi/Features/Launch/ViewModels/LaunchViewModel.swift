//
//  LaunchViewModel.swift
//  OoNavi
//
//  Created by gomoal on 2025/11/11.
//

import SwiftUI

final class LaunchViewModel: ObservableObject {
    @Published var state = LaunchState()
    
    func startLaunch(completion: @escaping () -> Void) {
        DispatchQueue.main.asyncAfter(deadline: .now() + state.duration) {
            completion()
        }
    }
}
