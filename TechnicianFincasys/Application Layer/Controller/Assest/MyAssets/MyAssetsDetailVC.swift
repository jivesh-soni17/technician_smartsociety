//
//  MyAssetsDetailVC.swift
//  TechnicianFincasys
//
//  Created by CHPL 2 on 15/07/22.
//

import UIKit

class MyAssetsDetailVC: BaseVC {
    var MyAssetsArray: MyAssetsModel!
    var Pagetitle = ""
    @IBOutlet weak var lblLocation: UILabel!
    @IBOutlet weak var lblCompanyAssest: UILabel!
    @IBOutlet weak var lblTypeAssest: UILabel!
    @IBOutlet weak var lblItemName: UILabel!
    @IBOutlet weak var lblItemDate: UILabel!
    @IBOutlet weak var lblItemHandoverDate: UILabel!
    @IBOutlet weak var lblPageTitle: UILabel!
    @IBOutlet weak var imgAssest: UIImageView!
  
    override func viewDidLoad() {
        super.viewDidLoad()
        lblLocation.text = MyAssetsArray.assets_location
        lblCompanyAssest.text = MyAssetsArray.assets_brand_name
        lblTypeAssest.text = MyAssetsArray.assets_category
        lblItemName.text = MyAssetsArray.assets_name
        lblItemDate.text = MyAssetsArray.item_purchase_date
        lblItemHandoverDate.text = MyAssetsArray.handover_date
        lblPageTitle.text = Pagetitle
        Utils.setImageFromUrl(imageView: imgAssest, urlString: MyAssetsArray.assets_file)
    }
    
    @IBAction func onClickBack(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    
}
