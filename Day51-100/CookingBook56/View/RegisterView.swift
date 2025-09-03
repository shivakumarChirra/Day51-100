//
//  RegisterView.swift
//  Cooking Book
//
//  Created by Netaxis on 28/08/25.
//

import SwiftUI

struct RegisterView: View {
    
    @StateObject var viewModel: RegisterViewModel  = RegisterViewModel()
    var body: some View {
        NavigationStack{
            ZStack{
                LinearGradient(colors: [.mint, .white], startPoint: .topTrailing, endPoint: .leading).ignoresSafeArea(.all)
                VStack{
                    ZStack{
                        
                        Image(systemName: "book.closed.fill")
                            .resizable()
                            .frame(width: 100, height: 100)
                            .foregroundStyle(.background3)
                        Image("cake")
                            .resizable()
                            .frame(width: 70, height: 70)
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                            .padding(.top, -24)
                            .padding(.leading, 15)
                    }
                    VStack(alignment: .leading) {
                        Text ("Username")
                            .font(.system(size: 15))
                        TextField("userName", text: $viewModel.userName)
                            .keyboardType (.emailAddress)
                            .textFieldStyle(AuthTextFieldStyle())
                        Text("Email")
                            .font(.system(size: 15))
                        TextField( "Email", text: $viewModel.email)
                            .keyboardType(.emailAddress)
                            .textFieldStyle(AuthTextFieldStyle())
                        Text ("Password" )
                            .font(.system(size: 15))
                        PasswordComponantView(showPassword:$viewModel.showPassword, password:$viewModel.password)
                        Button(action: {
                            viewModel.isPressed = true
                        },label:{
                            Text("Register")
                                .foregroundStyle(.white)
                                .padding(12)
                                .frame(maxWidth: .infinity)
                                .background(Color.gray
                                    .clipShape(RoundedRectangle(cornerRadius: 8)))
                        })
                        HStack {
                            Spacer ()
                            Text("Already have an account?")
                                . font(.system(size: 14))
                            Button(action: {
                                viewModel.presentLoginView.toggle()
                            },label: {
                                Text ("Login here now")
                                    .foregroundStyle(.white)
                                    .font(.system(size:14, weight:.semibold))
                            })
                            Spacer ()
                        }.padding(.top, 20)
                        
                    }
                    .padding()
                    .background(Color.gray.opacity(0.2)).cornerRadius(20)
                }
                .navigationDestination(isPresented: $viewModel.isPressed, destination: {
                    HomeView()
                })
                .padding(.horizontal, 20)
                .fullScreenCover(isPresented: $viewModel.presentLoginView) {
                    LoginView()
                    
                }
                
            }
        }
    }
}

#Preview {
    RegisterView()
}
