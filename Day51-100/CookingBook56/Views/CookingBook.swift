//
//  HomeView.swift
//  Cooking Book
//
//  Created by Netaxis on 28/08/25.
//

import SwiftUI

struct CookingBook: View {
    @StateObject var viewModel: HomeViewModel = HomeViewModel()
    fileprivate func ReceipeRow(receipe: Receipe) -> some View {
        VStack(alignment: .leading){
            Image(receipe.image)
                .resizable()
                .frame(width :imageWidth, height: imageHeight)
                .clipShape(RoundedRectangle(cornerRadius: 12,))
                .clipped()
            Text(receipe.name)
                .font(.system(size: 15, weight: .bold))
        }
    }
    
    let spacing : CGFloat  = 5
    let padding : CGFloat  = 5
    
    var imageWidth: CGFloat {
        let screenWidth = UIScreen.main.bounds.width
        return (screenWidth - (spacing * 2) - (padding * 2)) / 3
    }
    var imageHeight: CGFloat {
        return CGFloat(1.5) * imageWidth
    }
   // @EnvironmentObject sessionManager: SessionManager
    var body: some View {
        NavigationStack {
            VStack {
                HStack(spacing : spacing){
                    ForEach(0...2,id: \.self) { index in
                        NavigationLink {
                            ReceipeDetailView(receipe: Receipe.mockReceipes[index])
                        } label: {
                            ReceipeRow (receipe: Receipe.mockReceipes[index])
                                .foregroundStyle(.black)
                        }

                        
                    }
                    
                }
                .padding(.horizontal, padding)
                Spacer()
                Button(action: {
                    viewModel.showAddReceipe = true
                }, label:{
                    Text("Add Receipe")
                        
                })
                .padding()
                .buttonStyle(PrimaryButtonStyle())
            }
            .toolbar (content: {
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
        .sheet(isPresented: $viewModel.showAddReceipe) {
            AddReceipeView()
        }
}
}

#Preview {
    CookingBook()
}
