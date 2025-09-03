//
//  ReceipeDetailView.swift
//  Day51-100
//
//  Created by Netaxis on 29/08/25.
//

import SwiftUI

struct ReceipeDetailView: View {
    let receipe: Receipe
    var body: some View {
        VStack{
            Image(receipe.image)
                .resizable()
                .frame(width: 390, height: 300)
                .clipShape(RoundedRectangle(cornerRadius: 18))
                .overlay{
                    RoundedRectangle(cornerRadius: 18).stroke(.background2, lineWidth: 5)
                }
                .clipped()
            HStack {
                Text (receipe.name)
                    .font(.system(size: 22, weight: .semibold))
                Spacer ()
                Image (systemName: "clock.fill")
                    .font(.system(size: 15))
                Text("\(receipe.time) mins")
                    .font(.system(size: 15))
            }
            .padding(.top)
            .padding(.horizontal)
            Text (receipe.instructions)
                .font(.system(size: 15))
                .padding(.horizontal)
            Spacer()
        }
    }
}

#Preview {
    ReceipeDetailView(receipe: Receipe.mockReceipes[1])
}
