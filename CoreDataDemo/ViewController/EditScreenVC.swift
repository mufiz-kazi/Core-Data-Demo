//
//  EditScreenVC.swift
//  CoreDataDemo
//
//  Created by Rahil WOS on 04/12/24.
//

import UIKit

class EditScreenVC: UIViewController {

    @IBOutlet var vwBgAllTxtFild: [UIView]!
    @IBOutlet weak var btnUpdate: UIButton!
    @IBOutlet weak var txtFildMobile: UITextField!
    @IBOutlet weak var vwBgMobile: UIView!
    @IBOutlet weak var txtFildCity: UITextField!
    @IBOutlet weak var vwBgCity: UIView!
    @IBOutlet weak var txtFildEmail: UITextField!
    @IBOutlet weak var vwBgEmail: UIView!
    @IBOutlet weak var txtFildName: UITextField!
    @IBOutlet weak var vwBgName: UIView!
    @IBOutlet weak var imgProfile: UIImageView!
    @IBOutlet weak var vwBgImg: UIView!

    var studentData : Student?
    var index = 0
    var callback:((Bool) -> Void)?

    override func viewDidLoad() {
        super.viewDidLoad()
        setUpUI()
        
    }
    
    
    @IBAction func updateButtonTapped(_ sender: UIButton) {
        if txtFildCity.text == studentData?.city && txtFildEmail.text == studentData?.email && txtFildName.text == studentData?.name && txtFildMobile.text == studentData?.mobile {
            print("Nothing Changed!")
        }
        else {
            DatabaseHelper.sharedInstance.editData(object: ["name" : txtFildName.text ?? "","email" : txtFildEmail.text ?? "","city" : txtFildCity.text ?? "","mobile" : txtFildMobile.text ?? ""], index: index)
            print("Updated!")
            callback!(true)
            self.navigationController?.popViewController(animated: true)
        }

    }

}

extension EditScreenVC {
    func setUpUI() {
        for vws in vwBgAllTxtFild {
            vws.layer.cornerRadius = 12
        }
        
        btnUpdate.layer.cornerRadius = 24
        vwBgImg.layer.cornerRadius = 50
        imgProfile.layer.cornerRadius = imgProfile.frame.height / 2

        txtFildCity.text = studentData?.city
        txtFildEmail.text = studentData?.email
        txtFildName.text = studentData?.name
        txtFildMobile.text = studentData?.mobile
    }
}
