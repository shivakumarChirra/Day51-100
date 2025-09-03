//
//  PrimaryButtonStyle.swift
//  Day51-100
//
//  Created by Netaxis on 29/08/25.
//

import Foundation
import SwiftUI

struct PrimaryButtonStyle : ButtonStyle {
    
    func makeBody(configuration: Configuration) -> some View {
        configuration
            .label
            .foregroundStyle(.white)
            .padding(12)
            .frame(maxWidth: .infinity)
            .background(Color.mint
                .clipShape(RoundedRectangle(cornerRadius: 8)))
            
    }
}
