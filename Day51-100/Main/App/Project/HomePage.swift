//
//  HomePage.swift
//  shiv_projects
//
//  Created by Netaxis on 09/07/25.
//

import SwiftUI
struct HomePage: View {
    

    var body: some View {
        ZStack {
            LinearGradient(colors: [Color.purple.opacity(0.3), Color.white], startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()

            VStack(spacing: 30) {
                Spacer()
                VStack(spacing: 10) {
                  
                    HStack {
                        Image("netaxis")
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                            .frame(width: 150, height: 150)
                            .clipShape(Circle())
                            .overlay(Circle().stroke(Color.background1, lineWidth: 4))
                            .shadow(radius: 90)
                        
                        
                        
                        VStack(spacing: 20) {
                            Text("Welcome Back")
                                .font(.title.bold())
                            
                            Text("Shiva")
                                .font(.title.bold())
                                
                            
                            Text("Lets's Build New Today")
                                .font(.title3)
                                .foregroundColor(.secondary)
                        }
                    }
                    .frame(width: 390, height: 230)
                    
                    .shadow(radius: 10)
                    
                }
                
                
                VStack{
                    HomeCardView(icon: "quote.bubble.rtl", title: "Quote", description: "Learn One functionality A day. You Will Became A Developer One day.  ", color: .orange)
                        .foregroundStyle(.black)
                        .opacity(0.8)
                }
                .padding(.horizontal,10)
                VStack(spacing: 15) {
                    HStack{
                        NavigationLink(destination: ProfileView()){
                           
                            HomeCardView(icon: "clock.arrow.trianglehead.counterclockwise.rotate.90", title: "Recent Activities", description: " See My Projects", color: .gray)
                                .foregroundStyle(.black)
                        }
                        NavigationLink(destination: ProfileView()){
                            HomeCardView(icon: "chevron.left.slash.chevron.right", title: "achievements", description: "myAcchivements", color: .green.opacity(0.7))
                                .foregroundStyle(.black)
                        }
                    }
                    
                }
                .padding(.horizontal, 10)
                Spacer()
            }
            .padding(.top)
        }
    }
}

#Preview {
    HomePage( )
}





