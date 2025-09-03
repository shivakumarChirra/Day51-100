

//
//  LandmarkRow.swift
//  shiv_projects
//
//  Created by Netaxis on 08/07/25.
//

import SwiftUI

struct LandmarkRow: View {
    var landmark: Landmark59

    var body: some View {
        HStack {
            CircleImage5(image: landmark.image)
            Text(landmark.name)
                .fontWeight(.bold)
                .font(.system(size: 20))

            Spacer()
            
            
            if landmark.isFavorite {
                Image(systemName: "star.fill")
                    .foregroundStyle(.yellow)
            }
        }
    }
}

#Preview {
    
      return  Group {
            LandmarkRow(landmark: landmarks[0])
            
        }
    }

struct CircleImage5: View {
    var image: Image

    var body: some View {
        image
            .resizable()
            .scaledToFill()
            .frame(width:50,height:50)
            .clipShape(Circle())
            .overlay {
                Circle().stroke(.white, lineWidth: 4)
            }
            .shadow(radius: 7)
    }
}
