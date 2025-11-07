//
//  SwiftUIintroApp.swift
//  SwiftUIintro
//
//  Created by Giovanna Fazzi on 3/11/25.
//

import SwiftUI

@main
struct HabitApp: App {
    var body: some Scene {
        WindowGroup {
            SplashView(viewModel: SplashViewModel())
        }
    }
}
