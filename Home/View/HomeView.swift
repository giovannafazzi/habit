//
//  HomeView.swift
//  SwiftUIintro
//
//  Created by Giovanna Fazzi on 6/11/25.
//

import SwiftUI

struct HomeView: View {
    
    @ObservedObject var viewModel: HomeViewModel
    
    var body: some View{
        VStack(spacing: 0) {
            ZStack {
                Rectangle()
                    .fill(
                        RadialGradient(
                            gradient: Gradient(colors: [Color.blue, Color.white, Color.blue]),
                            center: .center,
                            startRadius: 30,
                            endRadius: 2000
                        )
                    )
                    .frame(height: 360) // altura do retangulo
                    .cornerRadius(60)
                    .edgesIgnoringSafeArea(.top)
                
                VStack( alignment: .leading, spacing: 20) {
                    Text("HOME")
                        .font(.title)
                        .fontWeight(.bold)
                        .foregroundColor(Color.white)
                        .offset(x: 5, y: 5)
                    
                    Text("Escrever conteúdo neste campo, encher linguiça")
                        .font(.headline)
                        .fontWeight(.bold)
                        .frame(width: 250)
                        .foregroundColor(Color.white)
                        .offset(x: -15, y: 5)
                    
                    Button(action: {
                        print("Botão clicado!")
                    }) {
                        Text("Clique aqui!")
                            .font(.headline)
                            .foregroundColor(.primary)
                            .padding(.horizontal, 35)
                            .padding(.vertical, 20)
                            .background(
                                RoundedRectangle(cornerRadius: 100)
                                    .fill(.ultraThinMaterial)
                                    .strokeBorder(Color.white.opacity(0.4), lineWidth: 1)
                                    .shadow(color: Color.black.opacity(0.2), radius: 5, x: 0, y:2)
                            )
                    }
                    .buttonStyle(.plain)
                    .offset(x: 5, y: 85)
                }
                .offset(x: -60, y: -80)
            }
            Spacer()
            
        }
    }
}
        
        struct HomeView_Previews: PreviewProvider {
            static var previews: some View {
                HomeView(viewModel: HomeViewModel())
            }
        }
