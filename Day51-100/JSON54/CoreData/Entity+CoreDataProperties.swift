//
//  Entity+CoreDataProperties.swift
//  Day51-100
//
//  Created by Netaxis on 29/08/25.
//
//

import Foundation
import CoreData


extension Entity {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<Entity> {
        return NSFetchRequest<Entity>(entityName: "Entity")
    }

    @NSManaged public var age: Int16
    @NSManaged public var jobRole: String?
    @NSManaged public var name: String?

}

extension Entity : Identifiable {

}
