//
//  SignUpViewModel.swift
//  SwiftUIintro
//
//  Created by Giovanna Fazzi on 7/11/25.
//

import SwiftUI
import Combine

class SignUpViewModel: ObservableObject {
    
    @Published var uiState: SignUpUIState = .none
    
    func SignUp() {
        self.uiState = .loading
        print("here")
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
            self.uiState = .error("Usuario já existente")
//            self.uiState = .goToHomeScreen
        }
    }
    
}

extension SignUpViewModel {
    func homeView() -> some View {
        return SignUpViewRouter.makeHomeView()
    }
}
