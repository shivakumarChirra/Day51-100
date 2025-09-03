//
//  LoginModel.swift
//  Cooking Book
//
//  Created by Netaxis on 28/08/25.
//

import Foundation

class LoginViewModel: ObservableObject {
    @Published var email: String = ""
    @Published var password: String = ""
    @Published var showPassword = false
    @Published var presentRegisterView: Bool = false
    @Published var isPressed: Bool = false
}
