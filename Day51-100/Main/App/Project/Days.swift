//
//  Day1.swift
//  shiv_projects
//
//  Created by Netaxis on 20/08/25.
//

import SwiftUI


struct Day51: View {
    var body: some View {
        ZStack {
            Designs.backgroundColor
                .ignoresSafeArea()

            VStack(spacing: 20) {
                Text("Day 51 Topics")
                    .font(.system(size: 40, weight: .bold))
                    .foregroundColor(.white)

                VStack(alignment: .leading, spacing: 12) {
                    TopicView(topic: "Import Ports of Request")
                    TopicView(topic: "Working on API")
                    TopicView(topic: "Working on JSON")
                    TopicView(topic: "Run App on iPhone or Simulator (11)")
                }
                .padding()
                .background(.background1.opacity(0.5))
                .cornerRadius(12)
                .shadow(radius: 8)
                .padding()
            }
        }
    }
}

struct Day52: View {
    var body: some View{
        ZStack{
            Designs.backgroundColor
                .ignoresSafeArea()
            VStack{
                Text("Day 52 Topics")
                        .font(.system(size: 50, weight: .heavy))
                        .foregroundStyle(Color.white)
                VStack(alignment: .leading, spacing: 12) {
                   TopicView(topic: " Introductionf ro concurrency")
                    TopicView(topic: "Thread and Queus")
                    TopicView(topic: "Async Await")
                    TopicView(topic: "Basic UI")
                    TopicView(topic: " ViewModel for the currecny App")
                    TopicView(topic: "currency Menu")
                    TopicView(topic: " Open Exchange Rate")
                }
                .padding()
                .background(.background1.opacity(0.5))
                .cornerRadius(12)
                .shadow(radius: 8)
                .padding()
            }
        }
    }
    
}

struct Day53: View {
    var body: some View{
        ZStack{
            Designs.backgroundColor
                .ignoresSafeArea()
            VStack{
                Text("Day 53 Topics")
                        .font(.system(size: 50, weight: .heavy))
                        .foregroundStyle(Color.white)
                VStack(alignment: .leading, spacing: 12) {
                   TopicView(topic: " Api Request using completion handler")
                    TopicView(topic: "Implicit Optionals and Force Unwrapping")
                    TopicView(topic: "codable ")
                    TopicView(topic: "task modifier ")
                    TopicView(topic: " loading and error message ")
                    TopicView(topic: "converting currencies ")
                    TopicView(topic: "focus state")
                }.padding()
                    .background(.background1.opacity(0.5))
                    .cornerRadius(12)
                    .shadow(radius: 8)
                    .padding()
            }
        }
    }
    
}

struct Day54: View {
    var body: some View{
        ZStack{
            Designs.backgroundColor
                .ignoresSafeArea()
            VStack{
                Text("Day 54 Topics")
                        .font(.system(size: 50, weight: .heavy))
                        .foregroundStyle(Color.white)
                VStack(alignment: .leading, spacing: 12) {
                    TopicView(topic: "  Introduction - Places App")
                    TopicView(topic: "Starter Project Overview")
                    TopicView(topic: "Google Maps and API Setup")
                    TopicView(topic: " API Client Setup ")
                    TopicView(topic: " URL Components")
                    TopicView(topic: " Fetching Nearby places")
                    TopicView(topic: " Place Model")
                }.padding()
                    .background(.background1.opacity(0.5))
                    .cornerRadius(12)
                    .shadow(radius: 8)
                    .padding()
            }
        }
    }
    
}

struct Day55: View {
    var body: some View{
        ZStack{
            Designs.backgroundColor
                .ignoresSafeArea()
            VStack{
                Text("Day 55 Topics")
                        .font(.system(size: 50, weight: .heavy))
                        .foregroundStyle(Color.white)
                VStack(alignment: .leading, spacing: 12) {
                    TopicView(topic: "Parsing JSON using coddle protocol")
                    TopicView(topic: " Json data and implementation")
                    TopicView(topic: " Parsing json using hashing Protocol")
                    TopicView(topic: " Json  DeCoder")
                   
                    
                }.padding()
                    .background(.background1.opacity(0.5))
                    .cornerRadius(12)
                    .shadow(radius: 8)
                    .padding()
            }
        }
    }
    
}

struct Day56: View {
    var body: some View{
        ZStack{
            Designs.backgroundColor
                .ignoresSafeArea()
            VStack{
                Text("Day 56 Topics")
                        .font(.system(size: 50, weight: .heavy))
                        .foregroundStyle(Color.white)
                VStack(alignment: .leading, spacing: 12) {
                    TopicView(topic: "Introduction")
                    TopicView(topic: " Introduction to Starter Project")
                    TopicView(topic: "LoginView Part 1")
                    TopicView(topic: "LoginView Part 2")
                    TopicView(topic: " LoginViewModeler")
                    TopicView(topic: "TextField Component")
                    TopicView(topic: "AuthTextFieldStyle")
                    TopicView(topic: "Toggle Password Visibility")
                    TopicView(topic: " Password Component View")
                    
                    
                   
                }.padding()
                    .background(.background1.opacity(0.5))
                    .cornerRadius(12)
                    .shadow(radius: 8)
                    .padding()
            }
        }
    }
    
}

struct Day57: View {
    var body: some View{
        ZStack{
            Designs.backgroundColor
                .ignoresSafeArea()
            VStack{
                Text("Day 57 Topics")
                        .font(.system(size: 50, weight: .heavy))
                        .foregroundStyle(Color.white)
                VStack(alignment: .leading, spacing: 12) {
                    TopicView(topic: "Register View")
                    TopicView(topic: "Sign Out View")
                    TopicView(topic: "Receipe Row")
                    TopicView(topic: "Data Essentials in SwiftUI ")
                    TopicView(topic: "Creating and combining views")
                    TopicView(topic: "BuildingList And Navigation")
                    
                    
                   
                }.padding()
                    .background(.background1.opacity(0.5))
                    .cornerRadius(12)
                    .shadow(radius: 8)
                    .padding()
            }
        }
    }
    
}
struct Day58: View {
    var body: some View{
        ZStack{
            Designs.backgroundColor
                .ignoresSafeArea()
            VStack{
                Text("Day 58 Topics")
                        .font(.system(size: 50, weight: .heavy))
                        .foregroundStyle(Color.white)
                VStack(alignment: .leading, spacing: 12) {
                   
                    TopicView(topic: "SwiftUI Path Way")
                    TopicView(topic: "Custom Button Style")
                    TopicView(topic: "Add receipe view model")
                    TopicView(topic: "transiton to observable ")
                    TopicView(topic: "finish prototype")
                    TopicView(topic: "Introduction")
                    TopicView(topic: "Basic Grid")
                    TopicView(topic: "Lazy grids")
                   
                }.padding()
                    .background(.background1.opacity(0.5))
                    .cornerRadius(12)
                    .shadow(radius: 8)
                    .padding()
            }
        }
    }
    
}

struct Day59: View {
    var body: some View{
        ZStack{
            Designs.backgroundColor
                .ignoresSafeArea()
            VStack{
                Text("Day 59 Topics")
                        .font(.system(size: 50, weight: .heavy))
                        .foregroundStyle(Color.white)
                VStack(alignment: .leading, spacing: 12) {
                    TopicView(topic: "creating and combine views ")
                    TopicView(topic: "building list and navigation ")
                    TopicView(topic: "handling user input ")
                    TopicView(topic: "drawing path and shapes")
                    TopicView(topic: "Animating views and transitions ")
                
                   
                }.padding()
                    .background(.background1.opacity(0.5))
                    .cornerRadius(12)
                    .shadow(radius: 8)
                    .padding()
            }
        }
    }
    
}

struct Day60: View {
    var body: some View{
        ZStack{
            Designs.backgroundColor
                .ignoresSafeArea()
            VStack{
                Text("Day 60 Topics")
                        .font(.system(size: 50, weight: .heavy))
                        .foregroundStyle(Color.white)
                VStack(alignment: .leading, spacing: 12) {
                
                    TopicView(topic: "Handling User Inputs")
                    TopicView(topic: "Drawing Paths and Shapes")
                
                   
                }
                .padding()
                    .background(.background1.opacity(0.5))
                    .cornerRadius(12)
                    .shadow(radius: 8)
                    .padding()
            }
        }
    }
    
}


struct Day61: View {
    var body: some View {
        ZStack {
            Designs.backgroundColor
                .ignoresSafeArea()

            VStack(spacing: 20) {
                Text("Day 51 Topics")
                    .font(.system(size: 40, weight: .bold))
                    .foregroundColor(.white)

                VStack(alignment: .leading, spacing: 12) {
                    
                    TopicView(topic: "Working on Animations")
                    TopicView(topic: "Animation View And Transitions")
                    
                }
                .padding()
                .background(.background1.opacity(0.5))
                .cornerRadius(12)
                .shadow(radius: 8)
                .padding()
            }
        }
    }
}
#Preview {
    Day60()
        }






