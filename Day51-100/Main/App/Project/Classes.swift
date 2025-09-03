//
//  MainView.swift
//  shiv_projects
//
//  Created by Netaxis on 07/07/25.
//

import SwiftUI
import Foundation

//structure for the deigns
struct Designs {
    static var profile = Image("profile")
    static var textColor: Color = Color("TextColor")
    static var headingColor: Color = Color("headingColor")
    static var imageBackgroundColor: Color = Color("imageBackgroundColor")
    static var linkColor: Color = Color("linksColor")
    static var backgroundColor = LinearGradient(colors: [Color.background1.opacity(0.8), Color.white], startPoint: .top, endPoint: .bottom)
    static var topicButtonColor: Color = Color("topicButtonColor")
}

//structure for the buttonLabel view
struct ButtonLabel: View {
    var text: String
    var linkColor :Color = Designs.linkColor
    var body: some View {
       
        Text(text)
            .foregroundStyle(linkColor)
            .padding(15)
            .overlay(UnevenRoundedRectangle(cornerRadii:.init(topLeading: 50, bottomLeading: 50, bottomTrailing: 50, topTrailing: 50))
                .stroke(Color.blue , lineWidth: 2))
            .font(.system(size: 30, weight: .bold, design: .default))
            
    }
}


//struct for thr dayview
struct DayView: View {
    var day: String
    var date: String
    var image: Image
    var Name: String

    var body: some View {
        HStack(alignment: .center, spacing: 53) {
            TaskRow(image: image)
            Text(Name)
                .font(.system(size: 18, weight: .bold))
                .foregroundColor(.primary)
            VStack(alignment: .leading, spacing: 5) {
                Text(day)
                    .font(.system(size: 15, weight: .bold))
                    .foregroundColor(.primary)
                Text(date)
                    .font(.system(size: 10, weight: .bold))
                    .foregroundColor(.primary)
            }
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.ultraThinMaterial)
        .cornerRadius(20)
        .shadow(color: .black.opacity(0.4), radius: 5, x: 1, y: 3)
    }
}


// struct for the Tipic View
struct TopicView: View{
    var topic: String

    var body: some View {
        HStack {
            Image(systemName: "checkmark.circle.fill")
                .foregroundColor(.green)
            Text(topic)
                .font(.system(size: 18, weight: .medium))
                .foregroundStyle(.white)
        }
        .padding(.vertical, 4)
    }
}





// struct for the button view
struct buttonView: View{
    var topicButtonName: String
    var body: some View {
        
        
        Text(topicButtonName)
            .font(.system(size: 20))
            .padding()
            .foregroundStyle(Color.white)
            .frame(width: 160,height: 50)
            .background(RoundedRectangle(cornerRadius: 10)
                .fill(Color(Designs.topicButtonColor)))
    }
}

struct TaskRow: View {
    var image: Image

    var body: some View {
        image
            .resizable()
            .frame(width: 30, height: 30)
            .foregroundStyle(.mint)
            .scaledToFit()
            .frame(width:50,height:50)
            .clipShape(RoundedRectangle(cornerRadius: 15, ))
            .overlay {
                RoundedRectangle(cornerRadius: 15, ).stroke(AppColors.gradient, lineWidth: 4)
            }
    }
}


struct AppColors {
    static let gradient = LinearGradient(
        gradient: Gradient(colors: [Color.indigo, Color.blue, Color.cyan]),
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
}

struct HomeCardView: View {
    let icon: String
    let title: String
    let description: String
    let color: Color
    var body: some View {
        HStack {
         
            Image(systemName: icon)
                .font(.system(size: 20))
                .foregroundColor(.white)
                .frame(width: 40, height: 40)
                .background(color)
                .clipShape(Circle())
                
            
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.system(size: 22, weight: .bold, design: .rounded))
                   
                Text(description)
                    .font(.subheadline)
                    .foregroundColor(.gray)
            }

            Spacer()
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(15)
        .shadow(color: .gray.opacity(0.3), radius: 5, x: 0, y: 3)
        
    }
}

#Preview{
    HomePage()
}
