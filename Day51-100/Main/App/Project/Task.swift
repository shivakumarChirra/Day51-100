//
//  Task.swift
//  shiv_projects
//
//  Created by Netaxis on 08/07/25.
//

import SwiftUI



struct Task: View {
    var body: some View {
        NavigationStack {
            ZStack {
                LinearGradient(colors: [Color.purple.opacity(0.3), Color.white], startPoint: .top, endPoint: .bottom)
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

                       

                        Text("Tasks")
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
                            Group {
                                NavigationLink(destination: JsonShowing()) {
                                    DayView(day: "Day 51", date: "21-08-25", image:  Image(systemName: "arrow.up.right.and.arrow.down.left.rectangle"), Name: "JSon Decoder")
                                }
                                NavigationLink(destination: CurrencyConverter()) {
                                    DayView(day: "Day 52", date: "22-08-25", image:  Image(systemName: "indianrupeesign.arrow.trianglehead.counterclockwise.rotate.90"), Name: "Currency App")
                                    
                                }
                                NavigationLink(destination: CurrencyConverter()) {
                                    DayView(day: "Day 53", date: "23-08-25", image: Image(systemName:"indianrupeesign.arrow.trianglehead.counterclockwise.rotate.90"), Name: "Currency App")
                                }
                                NavigationLink(destination: JSONView()) {
                                    DayView(day: "Day 54", date: "25-08-25", image: Image(systemName:"arrow.up.right.and.arrow.down.left.rectangle"), Name: "JSon CoreData")
                                }
                                NavigationLink(destination: CookingLoginView()) {
                                    DayView(day: "Day 54", date: "26-08-25", image: Image(systemName:"book.circle"),Name: " CookingBook")
                                }
                                NavigationLink(destination: CookingLoginView()) {
                                    DayView(day: "Day 55", date: "28-08-25", image: Image(systemName:"book.circle"), Name: " CookingBook")
                                }
                                NavigationLink(destination: LandMarkView()) {
                                    DayView(day: "Day 56", date: "29-08-25", image: Image(systemName:"location.circle"), Name: "LandmarkApp")
                                }
                                
                                NavigationLink(destination: LandMarkView()) {
                                    DayView(day: "Day 57", date: "30-09-25", image: Image(systemName:"location.circle"),Name: " LandmarkApp ")
                                }
                                NavigationLink(destination: Grids()) {
                                    DayView(day: "Day 58", date: "01-09-25", image: Image(systemName:"calendar"), Name: "Grids Layout")
                                }
                                NavigationLink (destination: LandMark59()){
                                    DayView(day: "Day59", date: "02-09-25", image: Image(systemName:"calendar"), Name: "LandmarkComplete")
                                }
                                NavigationLink (destination: Day60HandlingInput()){
                                    DayView(day: "Day60", date: "02-09-25", image: Image(systemName:"calendar"), Name: "HexagonalBadge")
                                }
                                NavigationLink (destination: CategoryHome()){
                                    DayView(day: "Day61", date: "03-09-25", image: Image(systemName:"calendar"), Name: "  AnimationView")
                                }

                            }
                        }
                        .padding(.horizontal)
                        .padding(.bottom, 30)
                    }
                }
                
            }
        }.navigationBarBackButtonHidden()
    }
}

#Preview {
        Task()
    }



