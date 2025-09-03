
//  ProfileView.swift
//  shiv_projects
//
//  Created by Netaxis on 07/07/25.
//

import SwiftUI

struct ProfileView: View {
  

    var body: some View {
        ZStack {
            LinearGradient(colors: [Color.purple.opacity(0.3), Color.white], startPoint: .topLeading, endPoint: .bottomTrailing)
                .ignoresSafeArea()
            
            
            VStack(spacing: 30) {
                Spacer()
                VStack(spacing: 10) {
                    HStack {
                        Image("profile")
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                            .frame(width: 150, height: 150)
                            .clipShape(Circle())
                            .overlay(Circle().stroke(Color.background1, lineWidth: 4))
                            .shadow(radius: 90)
                        
                        
                        
                        VStack(spacing: 20) {
                            Text("Shivakumar")
                                .font(.title.bold())
                            
                            Text("IOS Trainee")
                                .font(.title3)
                                .foregroundColor(.gray)
                            
                            Text("Employee Code: 227")
                                .font(.title3)
                                .foregroundColor(.secondary)
                        }
                    }
                    .frame(width: 390, height: 230)
                    
                    .shadow(radius: 10)
                    
                }
                VStack(alignment: .leading, spacing: 10){
                    HomeCardView(icon: "person.crop.circle", title: "About", description: " I am a Ios Developer and I am passionate about Swift and SwiftUI. I am also a learner and I am always eager to learn new things.", color: .mint.opacity(0.9))
                        .opacity(0.8)
                    
                }
                .padding(.horizontal, 10)
                
             
                VStack(spacing: 15) {
                    HStack{
                        
                        HomeCardView(icon: "checkmark.circle", title: "+ 1   Years", description: "Experience", color: .purple.opacity(0.7)).opacity(0.8)
                        
                  
                        HomeCardView(icon: "chevron.left.slash.chevron.right", title: "Follow me", description: " Git Hub", color: .green.opacity(0.7)).opacity(0.8)
                        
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
    ProfileView()
}



