//
//  CompletedCell.swift
//  TechnicianFincasys
//
//  Created by CHPL 2 on 15/07/22.
//

import UIKit

class CompletedCell: UITableViewCell {
    @IBOutlet weak var lblLocation: UILabel!
    @IBOutlet weak var lblCompanyAssest: UILabel!
    @IBOutlet weak var lblTypeAssest: UILabel!
    @IBOutlet weak var lblNameAssest: UILabel!
    @IBOutlet weak var imgAssest: UIImageView!
    @IBOutlet weak var lblDate: UILabel!
    @IBOutlet weak var lblCompletedRemark: UILabel!
    @IBOutlet weak var lblMaintenanceAmount: UILabel!
    @IBOutlet weak var lblCompletedMaintenance: UILabel!
    @IBOutlet weak var imgAssest1: UIImageView!
    @IBOutlet weak var imgAssest2: UIImageView!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
