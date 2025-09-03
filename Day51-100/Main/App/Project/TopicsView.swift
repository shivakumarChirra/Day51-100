//
//  TopicsView.swift
//  shiv_projects
//
//  Created by Netaxis on 09/07/25.
//

import SwiftUI

struct TopicsView: View {
    var body: some View {
        NavigationStack {
            ZStack {
                LinearGradient(colors: [Color.purple.opacity(0.3), Color.white], startPoint: .topLeading, endPoint: .bottomTrailing)
                    .ignoresSafeArea()
               

                VStack(spacing: 20) {
                    HStack (spacing:79){
                        NavigationLink(destination: MainProfile()) {
                            Image("profile")
                                .resizable()
                                .aspectRatio(contentMode: .fill)
                                .frame(width: 40, height: 40)
                                .clipShape(Circle())
                                .overlay(Circle().stroke(Color.white, lineWidth: 4))
                                .shadow(radius: 10)
                        }
                        Text("Topics")
                            .font(.system(size: 34, weight: .bold))
                            .foregroundColor(.white)
                        Image(systemName: "calendar")
                            .resizable()
                            .frame(width: 30, height: 30)
                            .foregroundColor(.white.opacity(0.7))
                    }
                    .padding(.horizontal)
                    ScrollView {
                        LazyVStack(spacing: 16) {
                            NavigationLink(destination: Day51()) {
                                DayView(day: "Day 51", date: "21-08-25", image: Image(systemName: "note.text"), Name: "JSon Decoder")
                            }
                            NavigationLink(destination: Day52()) {
                                DayView(day: "Day 52", date: "22-08-25", image: Image(systemName: "note.text"), Name: "Currency App")
                            }
                            NavigationLink(destination: Day53()) {
                                DayView(day: "Day 53", date: "23-08-25",image: Image(systemName: "note.text"), Name: "Currency App")
                            }
                            NavigationLink(destination: Day54()) {
                                DayView(day: "Day 54", date: "25-08-25", image: Image(systemName: "note.text"), Name: "JSon CoreData")
                            }
                            NavigationLink(destination: Day55()) {
                                DayView(day: "Day 55", date: "26-08-25", image: Image(systemName: "note.text"), Name: " CookingBook")
                            }
                            NavigationLink(destination: Day56()) {
                                DayView(day: "Day 56", date: "28-08-25", image:Image(systemName: "note.text"), Name: " CookingBook")
                            }
                            NavigationLink(destination: Day57()) {
                                DayView(day: "Day 57", date: "29-08-25", image: Image(systemName: "note.text"), Name: "LandmarkApp")
                            }
                            NavigationLink(destination: Day58()) {
                                DayView(day: "Day 58", date: "30-08-25", image:Image(systemName: "note.text"), Name: " Grids  Views ")
                            }
                            NavigationLink(destination: Day59()) {
                                DayView(day: "Day 59", date: "01-09-25", image: Image(systemName: "note.text"), Name: "Land  Mark  Favourites")
                            }
                            NavigationLink(destination: Day60()) {
                                DayView(day: "Day 60", date: "02-09-25", image: Image(systemName: "note.text"), Name: "HexagonalBadge")
                            }
                            NavigationLink(destination: Day61()) {
                                DayView(day: "Day 61", date: "03-09-25", image: Image(systemName: "note.text"), Name: "AnimationsView")
                            }
                        }
                        .padding(.horizontal)
                        .padding(.bottom, 30)
                    }
                }
                .padding(.top)
            }
        }
        .navigationBarBackButtonHidden()
    }
}
#Preview {
        TopicsView()
    
}
