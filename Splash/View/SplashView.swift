//
//  SplashView.swift
//  SwiftUIintro
//
//  Created by Giovanna Fazzi on 5/11/25.
//

import SwiftUI

struct SplashView: View {
    
    @ObservedObject var viewModel: SplashViewModel
    @State private var showErrorAlert = false
    @State private var errorMessage: String = ""
    
    var body: some View {
        Group {
            switch viewModel.uiState {
            case .loading:
                loadingView()
                    .onAppear(perform: viewModel.onAppear)
            case .goToSingInScreen:
                // navegar para a proxima tela
                viewModel.signInView()
            case .goToHomeScreen:
                Text("Carregar tela principal")
            case .error(let msg):
                loadingView()
                    .onAppear {
                        errorMessage = msg
                        showErrorAlert = true
                    }
            }
        }
        .alert("Habit", isPresented: $showErrorAlert, actions: {
            Button("Ok", role: .cancel) {
                // TODO: Ação após fechar alert
            }
        }, message: {
            Text(errorMessage)
        })
    }
}

extension SplashView {
    func loadingView() -> some View {
        ZStack {
            Image("logo")
                .resizable()
                .scaledToFit()
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .padding(20)
                .background(Color.white)
                .ignoresSafeArea()
        }
    }
}

struct SplashView_Previews: PreviewProvider {
    static var previews: some View {
        // Preview estável: forçamos um estado conhecido
        let viewModel = SplashViewModel()
        viewModel.uiState = .loading
        return SplashView(viewModel: viewModel)
    }
}
