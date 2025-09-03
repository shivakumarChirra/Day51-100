//
//  ContentView.swift
//  Cooking Book
//
//  Created by Netaxis on 28/08/25.
//

import SwiftUI

struct LoginView: View {
   
    @StateObject var viewModel: LoginViewModel = LoginViewModel()
    var body: some View {
        NavigationStack{
            ZStack{
                LinearGradient(colors: [.mint,.white], startPoint: .top, endPoint: .bottom).ignoresSafeArea()
                VStack {
                    ZStack{
                        
                        Image(systemName: "book.closed.fill")
                            .resizable()
                            .frame(width: 100, height: 100)
                            .foregroundStyle(.background2)
                        Image("cake")
                            .resizable()
                            .frame(width: 70, height: 70)
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                            .padding(.top, -24)
                            .padding(.leading, 15)
                    }
                    VStack(alignment: .leading) {
                        Text ("Email")
                            .font(.system(size: 15))
                        TextField("Email", text: $viewModel.email)
                            .textFieldStyle(AuthTextFieldStyle())
                        Text ("Password" )
                            .font(.system(size: 15))
                        PasswordComponantView(showPassword: $viewModel.showPassword, password: $viewModel.password)
                        
                        Button(action: {
                            viewModel.isPressed = true
                        },label:{
                            Text("Login")
                                .foregroundStyle(.white)
                                .padding(12)
                                .frame(maxWidth: .infinity)
                                .background(Color.gray
                                    .clipShape(RoundedRectangle(cornerRadius: 8)))
                        })
                        HStack {
                            Spacer ()
                            Text("Don't have an account?")
                                . font(.system(size: 14))
                            Button(action: {
                                viewModel.presentRegisterView.toggle()
                            },label: {
                                Text ("Register now")
                                    .font(.system(size:14, weight:.bold))
                                    .foregroundStyle(.white)
                            })
                            Spacer ()
                        }.padding(.top, 20)
                    }.padding()
                        .background(Color.gray.opacity(0.2)).cornerRadius(20)
                }.navigationDestination(isPresented: $viewModel.isPressed, destination: {
                    HomeView()
                })
                .padding(.horizontal)
                .fullScreenCover(isPresented: $viewModel.presentRegisterView) {
                    RegisterView()
                }
            }
        }
        
    }
}
    
    
#Preview {
    LoginView()
}
