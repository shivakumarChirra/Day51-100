//
//  AuthTextFieldStyle.swift
//  Cooking Book
//
//  Created by Netaxis on 28/08/25.
//

import Foundation
import SwiftUI

struct AuthTextFieldStyle : TextFieldStyle {
    
    
    func _body (configuration: TextField<Self._Label>) -> some View {
        VStack{
            configuration
                .font (.system(size: 14))
                . keyboardType(.emailAddress)
                . textInputAutocapitalization (.never)
            Rectangle ()
                . fill(Color.black)
                . frame (height: 1)
                .padding(.bottom, 15)
        }
    }
}
