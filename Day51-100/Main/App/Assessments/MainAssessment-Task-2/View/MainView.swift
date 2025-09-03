//
//  ContentView.swift
//  MainAssessment-Task-2
//
//  Created by Netaxis on 16/07/25.
//
import SwiftUI

struct MainView: View {
    @State var showAlert = false
    @State var user: String = "admin"
    @State var password: String = "admin"
    @State var navigateToGameView = false

    var body: some View {
        ZStack {
            LinearGradient(colors: [.gray, .white], startPoint: .topLeading, endPoint: .bottomTrailing)
                .ignoresSafeArea(edges: .all)
            
            VStack {
                Text("Welcome To Login Page!")
                    .font(.system(size: 30, weight: .bold))
                    .foregroundStyle(.white)
                    .padding(.bottom, 30)
                
                VStack(alignment: .leading, spacing: 15) {
                    Text("Name :")
                        .foregroundStyle(.black)
                        .font(.system(size: 20, weight: .bold))
                    
                    TextField("Enter Name", text: $user)
                        .frame(width: 200, height: 30)
                        .font(.system(size: 15))
                        .padding(.horizontal)
                        .background(Color.gray.opacity(0.2))
                        .cornerRadius(10)
                    
                    Text("Password :")
                        .foregroundStyle(.black)
                        .font(.system(size: 20, weight: .bold))
                    
                    SecureField("Enter Password", text: $password)
                        .frame(width: 200, height: 30)
                        .font(.system(size: 15))
                        .padding(.horizontal)
                        .background(Color.gray.opacity(0.2))
                        .cornerRadius(10)
                }
                .padding()

                Button(action: {
                    if !user.isEmpty && !password.isEmpty {
                        navigateToGameView = true
                    } else {
                        showAlert = true
                    }
                }) {
                    HStack {
                        Text("Log In")
                        Image(systemName: "arrowshape.forward.circle.fill")
                    }
                    .foregroundStyle(.white)
                    .padding()
                    .font(.system(size: 20, weight: .bold))
                    .background(Color.green.opacity(0.7))
                    .clipShape(Capsule())
                    .padding(.top, 30)
                }
                .alert(isPresented: $showAlert) {
                    Alert(title: Text("Missing Information"),
                          message: Text("Please enter  username and password."),
                          dismissButton: .default(Text("OK")))
                }

                
                NavigationLink(destination: GameView(user: user), isActive: $navigateToGameView) {
                    EmptyView()
                }
            }
            .navigationBarHidden(true)
            .padding()
        }
    }
}

#Preview {
    NavigationStack {
        MainView()
    }
}

