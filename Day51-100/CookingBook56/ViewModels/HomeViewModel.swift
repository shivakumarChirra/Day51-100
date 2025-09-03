//
//  HomeViewModel.swift
//  Cooking Book
//
//  Created by Netaxis on 29/08/25.
//

import Foundation

class HomeViewModel : ObservableObject {
    
    @Published var showAlert: Bool = false
    @Published var showAddReceipe: Bool = false
}
