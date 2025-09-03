//
//  Day51-100App.swift
//  Day51-100
//
//  Created by Netaxis on 29/08/25.
//

import SwiftUI
import CoreData

@main
struct Cooking_BookApp: App {
    
    let persistenceController = PersistenceController.shared
    
    var body: some Scene {
        WindowGroup {
            NavigationStack{
                MainProfile()
                    .environment(\.managedObjectContext, persistenceController.container.viewContext)
            }
        }
    }
}
