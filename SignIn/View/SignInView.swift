//
//  SignInView.swift
//  SwiftUIintro
//
//  Created by Giovanna Fazzi on 6/11/25.
//

import SwiftUI

struct SignInView: View {
    
    @ObservedObject var viewModel: SignInViewModel
    
    @State var email = ""
    @State var password = ""
    
    @State private var isShowingRegister = false
    
    var body: some View {
        ZStack {
            if case SignInUIState.goToHomeScreen = viewModel.uiState {
                viewModel.homeView()
            } else {
                NavigationStack {
                    ScrollView(showsIndicators: false) {
                        VStack(alignment: .center, spacing: 24) {
                            
                            Spacer(minLength: 36)
                            
                            Image("logo")
                                .resizable()
                                .scaledToFit()
                                .padding(.horizontal, 48)
                            
                            VStack(alignment: .leading, spacing: 12) {
                                // Campo de Email
                                Text("Email")
                                    .foregroundColor(.black)
                                    .font(.headline)
                                TextField("Digite seu email", text: $email)
                                    .textInputAutocapitalization(.never)
                                    .keyboardType(.emailAddress)
                                    .autocorrectionDisabled(true)
                                    .padding(12)
                                    .background(Color(.systemGray6))
                                    .cornerRadius(8)
                                
                                // Campo de Senha
                                Text("Senha")
                                    .foregroundColor(.black)
                                    .font(.headline)
                                SecureField("Digite sua senha", text: $password)
                                    .textInputAutocapitalization(.never)
                                    .autocorrectionDisabled(true)
                                    .padding(12)
                                    .background(Color(.systemGray6))
                                    .cornerRadius(8)
                            }
                            
                            Button(action: {
                                // Call the view model here (side effects belong in actions)
                                viewModel.login(email: email, password: password)
                            }) {
                                Text("Entrar")
                                    .foregroundColor(.white)
                                    .frame(maxWidth: .infinity)
                                    .padding()
                                    .background((email.isEmpty || password.isEmpty) ? Color.gray : Color.blue)
                                    .cornerRadius(10)
                            }
                            .disabled(email.isEmpty || password.isEmpty)
                            
                            VStack(spacing: 8) {
                                Text("Ainda não possui um login ativo?")
                                    .foregroundColor(Color.gray)
                                    .padding(.top, 12)
                                
                                Button("Realize seu cadastro") {
                                    isShowingRegister = true
                                }
                                
                                Text("Copyright @YYY")
                                    .foregroundColor(Color.gray)
                                    .font(Font.system(size: 16).bold())
                                    .padding(.top, 16)
                            }
                            
                            Spacer(minLength: 12)
                            
                            if case SignInUIState.error(let value) = viewModel.uiState {
                                Text("")
                                    .alert(isPresented: .constant(true)) {
                                        Alert(
                                            title: Text("Habit"),
                                            message: Text(value),
                                            dismissButton: .default(Text("Ok")) {
                                                // TODO: Ação após fechar alert
                                            })
                                    }
                            }
                        }
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .padding(.horizontal, 24)
                        .background(Color.white)
                    }
                    .navigationDestination(isPresented: $isShowingRegister) {
                        viewModel.signUpView()
                    }
                    .toolbar(.hidden, for: .navigationBar)
                }
            }
        }
    }
    
    struct SignInView_Previews: PreviewProvider {
        static var previews: some View {
            let viewModel = SignInViewModel()
            SignInView(viewModel: viewModel)
        }
    }
}
