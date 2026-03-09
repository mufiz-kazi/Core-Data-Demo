//
//  DatabaseHelper.swift
//  CoreDataDemo
//
//  Created by Rahil WOS on 04/12/24.
//

import Foundation
import UIKit
import CoreData

class DatabaseHelper {
    static var sharedInstance = DatabaseHelper()
    
    let context = (UIApplication.shared.delegate as? AppDelegate)?.persistentContainer.viewContext
    
    
    func saveData(object : [String:String]) {
        let student  = NSEntityDescription.insertNewObject(forEntityName: "Student", into: context!) as! Student
        
        student.name = object["name"]
        
        student.email = object["email"]
        
        student.city = object["city"]
        
        student.mobile = object["mobile"]
        
        do {
            try context?.save()
        }
        catch {
            
        print("Something went wrong!")
            
        }
    }
    
    func fetchData() -> [Student] {
        var student = [Student]()
        
        let fetchRequest = NSFetchRequest<NSManagedObject>(entityName: "Student")
        
        do {
            student = try context?.fetch(fetchRequest) as! [Student]
        }
        catch {
            print("Error while fetching data!")
        }
        return student
    }
    
    func deleteData(index : Int) -> [Student] {
        var student = fetchData()
        context?.delete(student[index])
        student.remove(at: index)
        do {
            try context?.save()
        }
        catch {
            print("Unable to delete the data!")
        }
        return student
    }
    
    func editData(object : [String : String],index : Int) {
        let student = fetchData()
        
        student[index].name = object["name"]
        student[index].email = object["email"]
        student[index].city = object["city"]
        student[index].mobile = object["mobile"]
        
        do {
            try context?.save()
        }
        catch  {
            print("error while editing data")
        }
    }
    
}
