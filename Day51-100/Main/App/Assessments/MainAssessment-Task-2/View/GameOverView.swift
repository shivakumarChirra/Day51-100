//
//  GameOverView.swift
//  MainAssessment-Task-2
//
//  Created by Netaxis on 16/07/25.
//

import SwiftUI

struct GameOverView: View {
    @State var score: Int = 0
    @State var baseRandomNumber: Int = 0
    @State var finalScore = 0
    @State var logOut = false
    var body: some View {
        ZStack {
            LinearGradient(colors: [.gray, .white], startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea(edges: .all)
            VStack{
                HStack{
                    Spacer()
                     
                    NavigationLink(destination: MainView()){
                        
                        HStack {
                            Text("Log Out ")
                            Image(systemName: "person.fill.badge.minus")
                        }
                            .foregroundStyle(.red)
                            .padding(5)
                            .background(Color.white)
                            .cornerRadius(9)
                    }
                    .padding(.horizontal)
                    .padding(.top, -300)
                    
                   
                }
                Text("GAME OVER!")
                    .font(.system(size: 30, weight: .bold))
                Text(" Your Final Score is = \(score) ")
                
            }.navigationBarHidden(true)
        }
    }
}

#Preview {NavigationStack{
    GameOverView()
}
    
}
