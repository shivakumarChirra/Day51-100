//
//  KeyWord.swift
//  City Tour
//
//  Created by Netaxis on 28/08/25.
//

import Foundation

enum KeyWord : Identifiable, CaseIterable , Codable{
    
    
    case cafe,
         restaurant,
         museum,
         park,
         hotel
    var id : Self {
        return self
    }
    var title : String {
        switch self{
        case .cafe:
            return "Cafe"
        case .restaurant:
            return "Restaurant"
        case .museum:
            return "Museum"
        case .park:
            return "Park"
        case .hotel:
            return "Hotel"
        }
        
    }
    var apiName : String {
        switch self{
        case .cafe:
            return "Cafe"
        case .restaurant:
            return "Restaurant"
        case .museum:
            return "Museum"
        case .park:
            return "Park"
        case .hotel:
            return "Hotel"
        }
    }
    
}
