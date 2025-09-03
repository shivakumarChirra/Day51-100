//
//  Assignments.swift
//  shiv_projects
//
//  Created by Netaxis on 011/09/25.
//

import SwiftUI

struct Assignments: View {
    var body: some View {
        NavigationStack {
            ZStack {
                LinearGradient(
                    colors: [Color.purple.opacity(0.3), Color.white],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
                
                VStack(spacing: 20) {
                    HStack (spacing:32){
                        NavigationLink(destination: MainProfile()) {
                            Image("profile")
                                .resizable()
                                .aspectRatio(contentMode: .fill)
                                .frame(width: 40, height: 40)
                                .clipShape(Circle())
                                .overlay(Circle().stroke(Color.white, lineWidth: 4))
                                .shadow(radius: 10)
                        }
                        Text("Assessment")
                            .font(.system(size: 34, weight: .bold))
                            .foregroundStyle(.white)
                        Image(systemName: "calendar")
                            .resizable()
                            .frame(width: 30, height: 30)
                            .foregroundColor(.white.opacity(0.7))

                    }
                    .padding(.horizontal)
                    

                    ScrollView {
                        VStack(spacing: 20) {
                            NavigationLink(destination: ProfileView()) {
                                DayView(day: "Day 67", date: "10-09-25", image: Image("assessment"), Name: "Sample Assessment- 3")
                            }

                            NavigationLink(destination: ProfileView()) {
                                DayView(day: "Day 68", date: "11-09-25", image: Image("assessment"), Name: "Main Assessment- 3")
                            }
                        }
                        .padding(.horizontal)
                        .padding(.bottom, 40)
                    }
                }
                
            }
        }
        .navigationBarBackButtonHidden()
    }
}
#Preview {
    
        Assignments()
    
}
