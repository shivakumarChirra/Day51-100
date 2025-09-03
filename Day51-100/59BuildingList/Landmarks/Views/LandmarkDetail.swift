
//
//  LandmarkDetail.swift
//  shiv_projects
//
//  Created by Netaxis on 08/07/25.
//


import SwiftUI

struct LandmarkDetail: View {
   

    
    var landmark: Landmark59
   
    var body: some View {
       
        ZStack{
           
            
            ScrollView {
                MapView(coordinate: landmark.locationCoordinate)
                    .clipShape(RoundedRectangle(cornerRadius: 8, ))
                    .frame(width: 390, height: 300)
                
                ZStack {
                    CircleImage59(image: landmark.image)
                        .frame(width: 150, height: 150)
                        .padding(.bottom, 2)
                }
                .padding(.top,-100)
                    
                
                VStack(alignment: .leading) {
                    Divider()
                    
                    Text("About \(landmark.name)")
                        .font(.title2)
                    Text(landmark.description)
                        .font(.system(size: 17, weight: .medium, design: .serif))
                }
                .padding()
                
            }
            .navigationTitle("\(landmark.name)")
            
            
        }
    }
}

#Preview {
   
      return LandmarkDetail(landmark: landmarks[1])
         
        
    
}

struct FavouriteButton59: View{
    @Binding var isSet: Bool
    
    var body: some View {
        Button {
            isSet.toggle()
        } label: {
            Label("Favorite", systemImage: isSet ? "star.fill" : "star")
                .labelStyle(.iconOnly)
                .foregroundStyle(isSet ? .yellow : .gray)
        }
        }
}
