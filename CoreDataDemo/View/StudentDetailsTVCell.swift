//
//  StudentDetailsTVCell.swift
//  CoreDataDemo
//
//  Created by Rahil WOS on 04/12/24.
//

import UIKit

class StudentDetailsTVCell: UITableViewCell {
    @IBOutlet weak var lblMobile: UILabel!
    @IBOutlet weak var lblCity: UILabel!
    @IBOutlet weak var lblEmail: UILabel!
    @IBOutlet weak var vwBgMain: UIView!
    @IBOutlet weak var lblName: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        vwBgMain.layer.cornerRadius = 26
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
    }
    func setData(data : Student) {
        lblName.text = data.name
        lblEmail.text = data.email
        lblCity.text = data.city
        lblMobile.text = data.mobile
    }
}

