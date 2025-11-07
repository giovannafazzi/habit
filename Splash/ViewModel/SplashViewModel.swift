//
//  SplashViewModel.swift
//  SwiftUIintro
//
//  Created by Giovanna Fazzi on 5/11/25.
//

import SwiftUI
import Combine

class SplashViewModel: ObservableObject {
    
    @Published var uiState: SplashUIState = .loading
    
    func onAppear() {
        DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
            //            self.uiState = .error("Erro na resposta do servidor")
            self.uiState = .goToSingInScreen
        }
    }
}

extension SplashViewModel {
    func signInView() -> some View {
        return SplashViewRouter.makeSignInView()
    }
}
