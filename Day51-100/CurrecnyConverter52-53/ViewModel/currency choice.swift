//
//  Currency MOdel.swift
//  Currency Converter
//
//  Created by Netaxis on 23/08/25.
//

import Foundation

import SwiftUI

struct Rates: Decodable {
    let rates: [String: Double]
}
enum CurrencyChoice : String, CaseIterable, Identifiable{
    var id : Self { self }
    
    case usa = "usa",
         argentina = "argentina",
         canada = "canada"
   
    
    func image()-> Image{
        switch self {
            case .usa:
            return Image("usa")
        case .argentina:
            return Image("argentina")
        case .canada:
            return Image("canada")
        }
    }
    
    func FetchMenuName () -> String {
        switch self {
            
        case .usa:
            return " 🇺🇸US Dollar"
        case .argentina:
            return "🇦🇷  argentina "
        case .canada:
            return " 🇨🇦canada"
        }
    }
}
