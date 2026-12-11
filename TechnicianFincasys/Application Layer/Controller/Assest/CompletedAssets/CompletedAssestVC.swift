//
//  CompletedAssestVC.swift
//  TechnicianFincasys
//
//  Created by CHPL 2 on 14/07/22.
//

import UIKit

class CompletedAssestVC: BaseVC {

    @IBOutlet weak var Tbv: UITableView!
    @IBOutlet weak var VwNoData: UIView!
    let itemCell = "CompletedCell"
    var MyAssetsArray = [MainCompletedModel]()
   
    override func viewDidLoad() {
        super.viewDidLoad()
        VwNoData.isHidden = true
        doCallMyCompletedMaintainceApi()
        Tbv.delegate = self
        Tbv.dataSource = self
        let centerNib = UINib(nibName: itemCell, bundle: nil)
        Tbv.register(centerNib, forCellReuseIdentifier: itemCell)
    }
   
    @IBAction func onClickBack(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
   
    func doCallMyCompletedMaintainceApi(){
        self.showProgress()
        let params = ["key":ServiceNameConstants.API_KEY,
                      "myCompletedMaintaince":"myCompletedMaintaince",
                      "society_id":doGetLocalDataUser().society_id!,
                      "emp_id":doGetLocalDataUser().emp_id!]
       
        debugPrint("param" , params)
        let request = AlamofireSingleTon.sharedInstance
        request.requestPost(serviceName: ServiceNameConstants.assetscontroller, parameters: params) { (json, error) in
            self.refreshControl.endRefreshing()
            self.hideProgress()
            
            if json != nil {
                
                do {
                    
                    let response = try JSONDecoder().decode(MaintenanceCompletedModel.self, from:json!)
                    if response.status == "200" {
                        self.MyAssetsArray = response.maintenance
                        if response.maintenance.count == 0 {
                            self.VwNoData.isHidden = false
                        }
                        self.Tbv.reloadData()
                    }else {
                        self.VwNoData.isHidden = false
                    }
                    debugPrint(json as Any)
                } catch {
                    debugPrint("parse error")
                }
            }
        }
    }
}


extension CompletedAssestVC : UITableViewDelegate,UITableViewDataSource {
   
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return MyAssetsArray.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        let data = MyAssetsArray[indexPath.row]
        let cellWithoutAudio = Tbv.dequeueReusableCell(withIdentifier: itemCell, for: indexPath)as! CompletedCell
        cellWithoutAudio.lblLocation.text = data.assets_location
        cellWithoutAudio.lblTypeAssest.text = data.assets_category
        cellWithoutAudio.lblNameAssest.text = data.assets_name
        cellWithoutAudio.lblCompanyAssest.text = data.assets_brand_name
        Utils.setImageFromUrl(imageView: cellWithoutAudio.imgAssest, urlString: data.assets_file)
        
        
        cellWithoutAudio.lblCompletedRemark.text = data.remark
        cellWithoutAudio.lblCompletedMaintenance.text = data.maintenance_complete_at
        cellWithoutAudio.lblMaintenanceAmount.text = data.maintenance_amount
        cellWithoutAudio.lblDate.text = data.maintenance_schedule_date
        
        return cellWithoutAudio
    }
  
   
}
