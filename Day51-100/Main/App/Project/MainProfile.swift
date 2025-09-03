//
//  MainView.swift
//  shiv_projects
//
//  Created by Netaxis on 09/07/25.
//

import SwiftUI
struct MainProfile: View {
    @State private var selectedTab = 0
    @Namespace private var animation
    
    var body: some View {
        ZStack {
            TabView(selection: $selectedTab) {
                HomePage()
                    .tag(0)
                    .tabItem {
                        Image(systemName: "house.fill")
                        Text("Home")
                    }
                ProfileView()
                    .tag(1)
                    .tabItem {
                        Image(systemName: "person.crop.circle")
                        Text("Profile")
                    }
                Task()
                    .tag(2)
                
                    .tabItem {
                        Image(systemName: "rectangle.grid.2x2.fill")
                        Text("Task")
                    }
                TopicsView()
                    .tag(3)
                    .tabItem {
                        Image(systemName: "calendar.badge.clock")
                        
                        Text("51-100")
                    }
                Assignments()
                    .tag(4)
                    .tabItem {
                        Image(systemName: "pencil.and.list.clipboard")
                        Text("Assignments")
                    }
            }
        }
        .navigationBarBackButtonHidden()
        .accentColor(.blue)
        
        .animation(.easeInOut, value: selectedTab)
    }
}



#Preview {
    NavigationStack{
        MainProfile()
    }
    
}

