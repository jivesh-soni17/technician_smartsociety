//
//  MaintenanceHomeCell.swift
//  TechnicianFincasys
//
//  Created by CHPL 2 on 14/07/22.
//

import UIKit
protocol FlagDelegate{
    func PassFlag(maintenance_date:String!,assets_id:String!,assets_maintenance_id:String!,assets_category_id:String!)
}
class MaintenanceHomeCell: UICollectionViewCell,UIImagePickerControllerDelegate, UINavigationControllerDelegate, UIAlertViewDelegate{
    var scheduleArray = [scheduleModel]()
    let itemCell = "MaintenanceCVCell"
    var delegate:FlagDelegate?
    
    @IBOutlet weak var HeightCV: NSLayoutConstraint!
    @IBOutlet weak var lblLocation: UILabel!
    @IBOutlet weak var lblCompanyAssest: UILabel!
    @IBOutlet weak var lblTypeAssest: UILabel!
    @IBOutlet weak var lblNameAssest: UILabel!
    @IBOutlet weak var imgAssest: UIImageView!
    @IBOutlet weak var tbvMaintenance: UITableView!
    
    @IBOutlet weak var vwBubble: UIView!
    @IBOutlet weak var vwBG: UIView!
    @IBOutlet weak var lblAttachment: UILabel!
    @IBOutlet weak var tfRemark: UITextField!
    @IBOutlet weak var tfAmount: UITextField!
    @IBOutlet weak var imgUpload: UIImageView!
    override func awakeFromNib() {
        super.awakeFromNib()
        let nib1 = UINib(nibName: itemCell, bundle: nil)
        tbvMaintenance.register(nib1, forCellReuseIdentifier: itemCell)
        tbvMaintenance.delegate = self
        tbvMaintenance.dataSource = self
        tbvMaintenance.reloadData()
    }
}

extension MaintenanceHomeCell: UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        
        return scheduleArray.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tbvMaintenance.dequeueReusableCell(withIdentifier: itemCell)as! MaintenanceCVCell
        let data = scheduleArray[indexPath.row]
        cell.lblDate.text = data.maintenance_day + " \(data.maintenance_date ?? "")"
        cell.lblName.text = data.vendor_name + " \(data.vendor_mobile ?? "")"
      
        if data.is_completed == true {
            cell.lblStatus.text = "Completed"
            cell.lblStatus.textColor = ColorConstant.green500
            cell.lblStatus.borderColor = ColorConstant.green500
            cell.vwBtn.isHidden = true
        }else{
            cell.lblStatus.text = "Work Pending"
            cell.lblStatus.textColor = .systemOrange
            cell.lblStatus.borderColor = .systemOrange
        }
        cell.lblTimePeriod.text = data.type
        cell.lblDateView.text = data.maintenance_date
        cell.btnCompleted.tag = indexPath.row
      cell.btnCompleted.addTarget(self, action: #selector(BtnRaiseBy(sender:)), for: .touchUpInside)
        
        return cell
    }
    @objc func BtnRaiseBy(sender:UIButton){
        self.delegate?.PassFlag(maintenance_date: scheduleArray[sender.tag].maintenance_date, assets_id: scheduleArray[sender.tag].assets_id, assets_maintenance_id: scheduleArray[sender.tag].assets_maintenance_id, assets_category_id: scheduleArray[sender.tag].assets_category_id)
    }
}
