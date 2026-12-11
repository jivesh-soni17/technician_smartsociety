//
//  UpcomingCell.swift
//  TechnicianFincasys
//
//  Created by CHPL 2 on 15/07/22.
//

import UIKit

class UpcomingCell: UICollectionViewCell {
    var scheduleArray = [scheduleModel]()
    let itemCell = "UpcomingTbvCell"
    
    @IBOutlet weak var HeightCV: NSLayoutConstraint!
    @IBOutlet weak var lblLocation: UILabel!
    @IBOutlet weak var lblCompanyAssest: UILabel!
    @IBOutlet weak var lblTypeAssest: UILabel!
    @IBOutlet weak var lblNameAssest: UILabel!
    @IBOutlet weak var lblMaintain: UILabel!
    @IBOutlet weak var imgAssest: UIImageView!
    @IBOutlet weak var vwSeprate: UIView!
    @IBOutlet weak var tbvMaintenance: UITableView!
    override func awakeFromNib() {
        super.awakeFromNib()
        
        let nib1 = UINib(nibName: itemCell, bundle: nil)
        tbvMaintenance.register(nib1, forCellReuseIdentifier: itemCell)
        tbvMaintenance.delegate = self
        tbvMaintenance.dataSource = self
        tbvMaintenance.reloadData()
    }

}

extension UpcomingCell: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
      
        return scheduleArray.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tbvMaintenance.dequeueReusableCell(withIdentifier: itemCell)as! UpcomingTbvCell
        let data = scheduleArray[indexPath.row]
        cell.lblDate.text = data.maintenance_day + " \(data.maintenance_date ?? "")"
        cell.lblName.text = data.vendor_name + " \(data.vendor_mobile ?? "")"
        
        if data.is_completed == true {
            cell.lblStatus.text = "Completed"
            cell.lblStatus.textColor = ColorConstant.green500
            cell.lblStatus.borderColor = ColorConstant.green500
        }else{
            cell.lblStatus.text = "Work Pending"
            cell.lblStatus.textColor = .systemOrange
            cell.lblStatus.borderColor = .systemOrange
        }
        cell.lblTimePeriod.text = data.type
        cell.lblDateView.text = data.maintenance_date
        
        return cell
    }
    
}
