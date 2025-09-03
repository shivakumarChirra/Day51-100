/*
See the LICENSE.txt file for this sample’s licensing information.

Abstract:
A view showing the details for a landmark.
*/

import SwiftUI

struct LandMarkView: View {
    var body: some View {
        
    ZStack{
     Color.black.opacity(0.1)
            .ignoresSafeArea(edges: .all)
        VStack {
            MapView57()
                .frame(height: 300)
                .padding(.top,-170)

            CircleImage57()
                .padding(.top,-160)
            
                VStack(alignment: .leading) {
                    Text("Turtle Rock")
                        .font(.title)
                    
                    HStack {
                        Text("Joshua Tree National Park")
                        Spacer()
                        Text("California")
                    }
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    
                    Divider()
                    
                    Text("About Turtle Rock")
                        .font(.title2)
                    Text("Descriptive text goes here.")
                }
                .padding()
                
            }
            Spacer()

            
        }
    }
}

#Preview {
    LandMarkView()
}
