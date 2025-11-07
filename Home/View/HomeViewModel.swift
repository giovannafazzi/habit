//
//  HomeViewModel.swift
//  SwiftUIintro
//
//  Created by Giovanna Fazzi on 6/11/25.
//

import SwiftUI
import Combine

final class HomeViewModel: ObservableObject {
    @Published var greeting: String = "Ola Home Page"
}
