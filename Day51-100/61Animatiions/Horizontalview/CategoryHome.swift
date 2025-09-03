//
//  CategoryHome.swift
//  Day51-100
//
//  Created by Netaxis on 03/09/25.
//

import SwiftUI

struct CategoryHome: View {
    var viewModel : ModelData = ModelData()
    
    var body: some View {
        NavigationStack {
            List {
                viewModel.features[1].image
                    .resizable()
                    .scaledToFill()
                    .frame(height: 200)
                    .clipped()
                    .listRowInsets(EdgeInsets())
                
                ForEach(viewModel.categories.keys.sorted(), id: \.self) { key in
                    CategoryRow61(categoryName: key, items: viewModel.categories[key]!)
                }                    .listRowInsets(EdgeInsets())
                
            }.navigationTitle("Featured")
            
        }
        
    }
}

#Preview {
    CategoryHome()
}
