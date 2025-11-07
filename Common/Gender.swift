//
//  Gender.swift
//  SwiftUIintro
//
//  Created by Giovanna Fazzi on 7/11/25.
//

import Foundation

enum Gender: String, CaseIterable, Identifiable {
    case male = "Masculino"
    case famale = "Feminino"
    
    var id: String {
        self.rawValue
    }
}
