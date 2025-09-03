//
//  RegisterViewModel.swift
//  Cooking Book
//
//  Created by Netaxis on 28/08/25.
//

import Foundation

class RegisterViewModel : ObservableObject {
    @Published var userName : String = ""
    @Published var email : String = ""
    @Published var showPassword  = false
    @Published var password : String = ""
    @Published var isPressed: Bool = false
    @Published var presentLoginView: Bool = false

}
