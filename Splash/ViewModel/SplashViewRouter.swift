//
//  SplashViewRouter.swift
//  SwiftUIintro
//
//  Created by Giovanna Fazzi on 6/11/25.
//

import SwiftUI

enum SplashViewRouter {
    
    static func makeSignInView() -> some View {
        let viewModel = SignInViewModel()
        return SignInView(viewModel: viewModel)
    }
    
}
