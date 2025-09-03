//
//  CircleImage59.swift
//  shiv_projects
//
//  Created by Netaxis on 08/07/25.
//

import SwiftUI

struct CircleImage59: View {
    var image: Image

    var body: some View {
        image
            .resizable()
            .scaledToFill()
            .frame(width:250,height:250)
            .clipShape(Circle())
            .overlay {
                Circle().stroke(.white, lineWidth: 4)
            }
            .shadow(radius: 7)
    }
}

#Preview {

        CircleImage59(image: Image("chincoteague"))
    
    
}
