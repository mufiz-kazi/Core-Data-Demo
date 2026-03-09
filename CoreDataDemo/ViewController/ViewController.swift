//
//  ViewController.swift
//  CoreDataDemo
//
//  Created by Rahil WOS on 04/12/24.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var btnShow: UIButton!
    @IBOutlet var allTxtFilds: [UITextField]!
    
    
    @IBOutlet var vwBgAllTxtFild: [UIView]!
    
    @IBOutlet weak var btnSave: UIButton!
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


    override func viewDidLoad() {
        super.viewDidLoad()
        setUpUI()
    }

    @IBAction func btnShowTapped(_ sender: UIButton) {
        let vc = storyboard?.instantiateViewController(withIdentifier: "DetailsVC") as! DetailsVC
        self.navigationController?.pushViewController(vc, animated: true)

    }
    @IBAction func saveButtonTapped(_ sender: UIButton) {
        if txtFildCity.text == "" || txtFildName.text == "" || txtFildEmail.text == "" || txtFildMobile.text == "" {
            print("Please Enter Values!")
        }
        else {
            let dict = ["name" : txtFildName.text ?? "","email" : txtFildEmail.text ?? "","city" : txtFildCity.text ?? "","mobile" : txtFildMobile.text ?? ""]
            
            DatabaseHelper.sharedInstance.saveData(object: dict)
            let vc = storyboard?.instantiateViewController(withIdentifier: "DetailsVC") as! DetailsVC
            self.navigationController?.pushViewController(vc, animated: true)
        }
    }
    
}

extension ViewController {
    func setUpUI() {
        for vws in vwBgAllTxtFild {
            vws.layer.cornerRadius = 12
        }
        for filds in allTxtFilds {
            filds.layer.cornerRadius = 12
        }
        btnShow.layer.cornerRadius = 18
        btnSave.layer.cornerRadius = 24
        vwBgImg.layer.cornerRadius = 50
        imgProfile.layer.cornerRadius = imgProfile.frame.height / 2
        vwBgImg.backgroundColor = .white.withAlphaComponent(0.8)
    }
}
