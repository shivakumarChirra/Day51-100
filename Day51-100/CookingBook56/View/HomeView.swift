//
//  HomeView.swift
//  Cooking Book
//
//  Created by Netaxis on 28/08/25.
//

import SwiftUI

struct HomeView: View {
    @StateObject var viewModel: HomeViewModel = HomeViewModel()
    let spacing : CGFloat  = 5
    var imageWidth: CGFloat {
        let screenWidth = UIScreen.main.bounds.width
        return (screenWidth - (spacing * 2)) / 3
    }
    var imageHeight: CGFloat {
        
        return CGFloat(1.5) * imageWidth
    }
   // @EnvironmentObject sessionManager: SessionManager
    var body: some View {
        NavigationStack {
            VStack {
                HStack{
                    VStack{
                        Image(Receipe.mockReceipes[0].image)
                            .resizable()
                            .frame(width :imageWidth, height: imageHeight)
                            .clipShape(RoundedRectangle(cornerRadius: 12,))
                            .clipped()
                    }
                    VStack{
                        Image(Receipe.mockReceipes[0].image)
                            .resizable()
                            .frame(width :imageWidth, height: imageHeight)
                            .clipShape(RoundedRectangle(cornerRadius: 12,))
                            .clipped()
                    }
                    VStack{
                        Image(Receipe.mockReceipes[0].image)
                            .resizable()
                            .frame(width :imageWidth, height: imageHeight)
                            .clipShape(RoundedRectangle(cornerRadius: 12,))
                            .clipped()
                    }
                }
            }
            . toolbar (content: {
                ToolbarItem(placement: .topBarTrailing) {
                    Button(action: {
                        viewModel.showAlert = true
                    }, label: {
                           Image(systemName: "gearshape.fill")
                            .foregroundStyle(.black)
                          
                })
            }
        })
            .alert("Are you sure to want to sign out?", isPresented: $viewModel.showAlert) {
                Button("Sign Out", role: .destructive) {
                   // sessionManager.sessionState.logout()
                }
                Button("cancel", role: .cancel) {
                    
                }
            }
    }
}
}

#Preview {
    HomeView()
}
