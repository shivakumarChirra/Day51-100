//
//  AddReceipeViewModel.swift
//  Day51-100
//
//  Created by Netaxis on 30/08/25.
//

import Foundation

class AddReceipeViewModel: ObservableObject {
   
   @Published var receipeName = ""
   @Published var preparationTime = 0
   @Published var instructions = ""
}
