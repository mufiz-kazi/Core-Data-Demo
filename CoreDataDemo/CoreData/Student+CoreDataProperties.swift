//
//  Student+CoreDataProperties.swift
//  CoreDataDemo
//
//  Created by Rahil WOS on 04/12/24.
//
//

import Foundation
import CoreData


extension Student {

    @nonobjc public class func fetchRequest() -> NSFetchRequest<Student> {
        return NSFetchRequest<Student>(entityName: "Student")
    }

    @NSManaged public var name: String?
    @NSManaged public var email: String?
    @NSManaged public var city: String?
    @NSManaged public var mobile: String?

}

extension Student : Identifiable {

}
