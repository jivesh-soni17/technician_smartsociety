//
//  MissedCell.swift
//  TechnicianFincasys
//
//  Created by CHPL 2 on 15/07/22.
//

import UIKit

class MissedCell: UITableViewCell {
    @IBOutlet weak var lblLocation: UILabel!
    @IBOutlet weak var lblCompanyAssest: UILabel!
    @IBOutlet weak var lblTypeAssest: UILabel!
    @IBOutlet weak var lblNameAssest: UILabel!
    @IBOutlet weak var imgAssest: UIImageView!
    @IBOutlet weak var lblDate: UILabel!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
}
