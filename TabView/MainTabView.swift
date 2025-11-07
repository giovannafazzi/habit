//
//  TabView.swift
//  SwiftUIintro
//
//  Created by Giovanna Fazzi on 7/11/25.
//

import SwiftUI

struct MainTabView: View {
    @StateObject var viewModel: HomeViewModel
    
    var body: some View {
        TabView {
            HomeView(viewModel: viewModel)
                .tabItem {
                    Image(systemName: "house")
                    Text("Home")
                }

            PrimeiraPaginaView()
                .tabItem {
                    Image(systemName: "heart")
                    Text("Favoritos")
                }
        }
        .background(Color.white.opacity(0.8))
        .tint(.black)
    }
}

