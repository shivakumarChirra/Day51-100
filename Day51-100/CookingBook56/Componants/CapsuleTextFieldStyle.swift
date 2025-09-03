//
//  CapsuleTextFieldStyle.swift
//  Day51-100
//
//  Created by Netaxis on 29/08/25.
//

import Foundation

import SwiftUI

struct CapsuleTextFieldStyle: TextFieldStyle {
    func _body (configuration: TextField<Self._Label>) ->
    some View {
        configuration
            .padding()
            .background (
                Capsule()
                    .fill(Color.imageBackground)
            )}
}
