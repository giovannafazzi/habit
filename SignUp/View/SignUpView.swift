//
//  SignUpView.swift
//  SwiftUIintro
//
//  Created by Giovanna Fazzi on 7/11/25.
//

import SwiftUI

struct SignUpView: View {
    
    @State var fullName = ""
    @State var email = ""
    @State var password = ""
    @State var document = ""
    @State var phone = ""
    @State var birthday = ""
    @State var gender = Gender.male
    
    @ObservedObject var viewModel: SignUpViewModel
    
    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack(alignment: .center, spacing: 24) {
                    
                    Spacer(minLength: 36)
                    
                    Image("logo")
                        .resizable()
                        .scaledToFit()
                        .padding(.horizontal, 48)
                    
                    VStack(alignment: .leading, spacing: 12) {
                        // Nome completo
                        Text("Nome completo")
                            .foregroundColor(.black)
                            .font(.headline)
                        TextField("Digite seu nome completo", text: $fullName)
                            .textInputAutocapitalization(.words)
                            .autocorrectionDisabled(true)
                            .padding(12)
                            .background(Color(.systemGray6))
                            .cornerRadius(8)
                        
                        // Email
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
                        
                        // Senha
                        Text("Senha")
                            .foregroundColor(.black)
                            .font(.headline)
                        SecureField("Digite sua senha", text: $password)
                            .textInputAutocapitalization(.never)
                            .autocorrectionDisabled(true)
                            .padding(12)
                            .background(Color(.systemGray6))
                            .cornerRadius(8)
                        
                        // Documento
                        Text("Documento")
                            .foregroundColor(.black)
                            .font(.headline)
                        TextField("Digite seu documento", text: $document)
                            .textInputAutocapitalization(.never)
                            .keyboardType(.numbersAndPunctuation)
                            .autocorrectionDisabled(true)
                            .padding(12)
                            .background(Color(.systemGray6))
                            .cornerRadius(8)
                        
                        // Telefone
                        Text("Telefone")
                            .foregroundColor(.black)
                            .font(.headline)
                        TextField("Digite seu telefone", text: $phone)
                            .textInputAutocapitalization(.never)
                            .keyboardType(.phonePad)
                            .autocorrectionDisabled(true)
                            .padding(12)
                            .background(Color(.systemGray6))
                            .cornerRadius(8)
                        
                        // Data de nascimento
                        Text("Data de nascimento")
                            .foregroundColor(.black)
                            .font(.headline)
                        TextField("DD/MM/AAAA", text: $birthday)
                            .textInputAutocapitalization(.never)
                            .keyboardType(.numbersAndPunctuation)
                            .autocorrectionDisabled(true)
                            .padding(12)
                            .background(Color(.systemGray6))
                            .cornerRadius(8)
                        
                        // Genero
                        Text("Gênero")
                            .foregroundColor(.black)
                            .font(.headline)
                        genderField
                    }
                    
                    Button(action: {
                        // TODO: Implementar cadastro (chamar ViewModel quando existir)
                        viewModel.SignUp()
                    }) {
                        Text("Cadastrar")
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(
                                (fullName.isEmpty || email.isEmpty || password.isEmpty)
                                ? Color.gray
                                : Color.blue
                            )
                            .cornerRadius(10)
                        
                    }
                    .disabled(fullName.isEmpty || email.isEmpty || password.isEmpty)
                    
                    Spacer(minLength: 12)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .padding(.horizontal, 24)
                .background(Color.white)
            }
            .toolbar(.hidden, for: .navigationBar)
            
            if case SignUpUIState.error(let value) = viewModel.uiState {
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
    }
}

extension SignUpView {
    var genderField: some View {
        Picker("Gênero", selection: $gender) {
            ForEach(Gender.allCases) { item in
                Text(item.rawValue).tag(item)
            }
        }
        .pickerStyle(.segmented)
    }
}

struct SignUpView_Previews: PreviewProvider {
    static var previews: some View {
        let viewModel = SignUpViewModel()
        SignUpView(viewModel: viewModel)
    }
}
