//
//  PasswordComponantView.swift
//  Cooking Book
//
//  Created by Netaxis on 28/08/25.
//

import SwiftUI

struct PasswordComponantView: View {
    @Binding var showPassword : Bool
    @Binding var password : String
    var body: some View {
        if showPassword {
            TextField("Password", text: $password)
                .textFieldStyle(AuthTextFieldStyle())
                .overlay(alignment: .trailing) {
                    Button(action:{
                        showPassword = false
                    }, label: {
                        Image(systemName: "eye")
                            .padding(.bottom)
                            .foregroundStyle(.black)
                    })
                }
        }else {
            VStack{
                SecureField("Password", text: $password)
                    . font(.system(size: 14))
                    
                
                
                Rectangle()
                    . frame (height: 1)
                    .padding (.bottom, 15)
            }
            .overlay(alignment: .trailing) {
                Button(action: {
                    showPassword = true
                }, label: {
                    Image(systemName: "eye.slash")
                        .padding(.bottom)
                        .foregroundStyle(.black)
                })
            }
        }
    }
}

#Preview {
    PasswordComponantView(showPassword: .constant(false), password: .constant(""))
}
