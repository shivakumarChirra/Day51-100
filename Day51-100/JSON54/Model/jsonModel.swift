//
//  jsonModel.swift
//  json
//
//  Created by Netaxis on 21/08/25.
//

import Foundation

struct UserDetails: Codable, Identifiable {
    var id = UUID()
    var name: String
    var age: Int
    var jobRole: String
}
