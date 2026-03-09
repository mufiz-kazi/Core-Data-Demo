//
//  DetailsVC.swift
//  CoreDataDemo
//
//  Created by Rahil WOS on 04/12/24.
//

import UIKit

class DetailsVC: UIViewController {

    @IBOutlet weak var tblStudents: UITableView!

    var studentData = [Student]()
    override func viewDidLoad() {
        super.viewDidLoad()
        setUpUI()
    }
    
}

extension DetailsVC {
    func setUpUI() {
        studentData = DatabaseHelper.sharedInstance.fetchData()
        tblStudents.register(UINib(nibName: "StudentDetailsTVCell", bundle: nil), forCellReuseIdentifier: "StudentDetailsTVCell")
       
    }
}

extension DetailsVC : UITableViewDelegate,UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return studentData.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "StudentDetailsTVCell") as! StudentDetailsTVCell
        cell.setData(data: studentData[indexPath.row])
        cell.selectionStyle = .none
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 150
    }
    func tableView(_ tableView: UITableView, canEditRowAt indexPath: IndexPath) -> Bool {
        return true
    }
    
    func tableView(_ tableView: UITableView, commit editingStyle: UITableViewCell.EditingStyle, forRowAt indexPath: IndexPath) {
        if editingStyle == .delete {
            studentData = DatabaseHelper.sharedInstance.deleteData(index: indexPath.row)
            self.tblStudents.deleteRows(at: [indexPath], with: .automatic)
        }
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let vc = storyboard?.instantiateViewController(withIdentifier: "EditScreenVC") as! EditScreenVC
        vc.studentData = studentData[indexPath.row]
        vc.index = indexPath.row
        vc.callback = { value in
            if value {
                self.studentData = DatabaseHelper.sharedInstance.fetchData()
                self.tblStudents.reloadData()
            }
        }
        self.navigationController?.pushViewController(vc, animated: true)
    }
}
