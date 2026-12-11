//
//  NotificationCell.swift
//  TechnicianFincasys
//
//  Created by Amit Gohel on 01/11/21.
//

import UIKit

class NotificationCell: UITableViewCell {

    @IBOutlet weak var mainView: UIView!
    @IBOutlet weak var lblComplainTitle: UILabel!
    @IBOutlet weak var lblComplainDes: UILabel!
    @IBOutlet weak var lblComplainDate: UILabel!
    @IBOutlet weak var imgNotification: UIImageView!
    
    var deleteClouser : (()->())!
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        setThreeCorner(viewMain: mainView)
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    @IBAction func onClickDelete(_ sender: Any) {
        deleteClouser!()
    }
    func setThreeCorner(viewMain : UIView) {
        viewMain.layer.maskedCorners = [.layerMaxXMinYCorner,.layerMinXMaxYCorner,.layerMinXMinYCorner]
    }
    
}
