//
//  CategoryItem.swift
//  Day51-100
//
//  Created by Netaxis on 03/09/25.
//

import SwiftUI

struct CategoryItem: View {
    var landmark: Landmark59
    
    var body: some View {
        VStack(alignment: .leading) {
                    landmark.image
                        .resizable()
                        .frame(width: 155, height: 155)
                        .cornerRadius(5)
                    Text(landmark.name)
                        .font(.caption)
                }
                .padding(.leading, 15)
    }
}

#Preview {
    CategoryItem(landmark: landmarks[6])
}
