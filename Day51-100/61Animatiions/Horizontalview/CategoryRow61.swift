//
//  CategoryRow61.swift
//  Day51-100
//
//  Created by Netaxis on 03/09/25.
//

import SwiftUI

struct CategoryRow61: View {
    var categoryName: String
       var items: [Landmark59]
    
    var body: some View {
        VStack(alignment: .leading) {
                   Text(categoryName)
                       .font(.headline)
                       .padding(.leading, 15)
                       .padding(.top, 5)


            ScrollView(.horizontal, showsIndicators: false) {
                         HStack(alignment: .top, spacing: 0) {
                             ForEach(items) { landmark in
                                 NavigationLink {
                                     LandmarkDetail(landmark: landmark)
                                 } label: {
                                     CategoryItem(landmark: landmark)
                                 }
                             }
                         }
                     }
                     .frame(height: 185)
               }
    }
}

#Preview{
    CategoryRow61(categoryName: landmarks[0].category.rawValue, items:  Array(landmarks.prefix(4)))
}

