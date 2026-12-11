//
//  MaintenanceCVCell.swift
//  TechnicianFincasys
//
//  Created by CHPL 2 on 14/07/22.
//

import UIKit

class MaintenanceCVCell: UITableViewCell {

    @IBOutlet weak var vwBtn: UIView!
    @IBOutlet weak var lblStatus: UILabel!
    @IBOutlet weak var lblDateView: UILabel!
    @IBOutlet weak var lblName: UILabel!
    @IBOutlet weak var lblTimePeriod: UILabel!
    @IBOutlet weak var btnCompleted: UIButton!
    @IBOutlet weak var lblDate: UILabel!
    var context : BaseVC!
    override func awakeFromNib() {
        super.awakeFromNib()
        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

       
    }
    

  
}
