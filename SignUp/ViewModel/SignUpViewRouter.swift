//
//  SignUpViewRouter.swift
//  SwiftUIintro
//
//  Created by Giovanna Fazzi on 7/11/25.
//

import SwiftUI

enum SignUpViewRouter {
    
    static func makeHomeView() -> some View {
        let viewModel = HomeViewModel()
        return HomeView(viewModel: viewModel)
    }
    
}

