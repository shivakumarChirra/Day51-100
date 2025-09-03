
//
//  LandmarkList.swift
//  shiv_projects
//
//  Created by Netaxis on 08/07/25.
//

import SwiftUI

struct LandmarkList: View {
    
    @State private var showFavoritesOnly = false
    var filteredLandmarks: [Landmark59] {
        landmarks.filter { landmark in
               (!showFavoritesOnly || landmark.isFavorite)
           }
       }
    var body: some View {
      
        NavigationStack {
            List {
                Toggle(isOn: $showFavoritesOnly) {
                    Text("Favorites")
                }
                ForEach(filteredLandmarks) { landmark in
                    NavigationLink {
                        LandmarkDetail(landmark: landmark)
                    } label: {
                        LandmarkRow(landmark: landmark)
                    }
                }
            }.listSectionSeparator(.hidden)
            .animation(.default, value: filteredLandmarks)
                .navigationTitle("Places")
            }
            
       
    }
}

#Preview {

        LandmarkList()
    
}

