//
//  JsonShowingModel.swift
//  Day51-100
//
//  Created by Netaxis on 29/08/25.
//

import Foundation


struct Donut: Codable, Identifiable {
    let id: String
    let type: String
    let name: String
    let image: ImageInfo
    let thumbnail: ImageInfo
}

struct ImageInfo: Codable {
    let url: String
    let width: Int
    let height: Int
}
