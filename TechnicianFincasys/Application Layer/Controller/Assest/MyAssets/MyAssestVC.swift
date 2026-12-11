//
//  MyAssestVC.swift
//  TechnicianFincasys
//
//  Created by CHPL 2 on 14/07/22.
//

import UIKit

class MyAssestVC: BaseVC {
    
    @IBOutlet weak var Tbv: UITableView!
    @IBOutlet weak var VwNoData: UIView!
    let itemCell = "MyAssetsCell"
    var MyAssetsArray = [MyAssetsModel]()
    override func viewDidLoad() {
        super.viewDidLoad()
        VwNoData.isHidden = true
        Tbv.delegate = self
        Tbv.dataSource = self
        let centerNib = UINib(nibName: itemCell, bundle: nil)
        Tbv.register(centerNib, forCellReuseIdentifier: itemCell)
        doCallGetAssestApi()
        
    }
    

    @IBAction func onClickBack(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    
    
    func doCallGetAssestApi(){
        self.showProgress()
        let params = ["key":ServiceNameConstants.API_KEY,
                      "getAssets":"getAssets",
                      "society_id":doGetLocalDataUser().society_id!,
                      "emp_id":doGetLocalDataUser().emp_id!]
       
        debugPrint("param" , params)
        let request = AlamofireSingleTon.sharedInstance
        request.requestPost(serviceName: ServiceNameConstants.assetscontroller, parameters: params) { (json, error) in
            self.refreshControl.endRefreshing()
            self.hideProgress()
            
            if json != nil {
                
                do {
                    
                    let response = try JSONDecoder().decode(MyAssetsResponse.self, from:json!)
                    if response.status == "200" {
                        self.MyAssetsArray = response.assets
                        if response.assets.count == 0 {
                            self.VwNoData.isHidden = false
                        }
                        self.Tbv.reloadData()
                    }else {
                        self.VwNoData.isHidden = false
                        self.showAlertMessage(title: "", msg: response.message)
                    }
                    debugPrint(json as Any)
                } catch {
                    debugPrint("parse error")
                }
            }
        }
    }
}

extension MyAssestVC : UITableViewDelegate,UITableViewDataSource {
   
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return MyAssetsArray.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        let data = MyAssetsArray[indexPath.row]
        let cellWithoutAudio = Tbv.dequeueReusableCell(withIdentifier: itemCell, for: indexPath)as! MyAssetsCell
        cellWithoutAudio.lblName.text = data.assets_name
        cellWithoutAudio.lblLocation.text = data.assets_location
        cellWithoutAudio.lblType.text = data.assets_category
        cellWithoutAudio.lblBrand.text = data.assets_brand_name
        Utils.setImageFromUrl(imageView: cellWithoutAudio.imgProduct, urlString: data.assets_file)
        return cellWithoutAudio


    }
  
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let nextVC = self.storyboard?.instantiateViewController(withIdentifier: "idMyAssetsDetailVC") as! MyAssetsDetailVC
        nextVC.MyAssetsArray = MyAssetsArray[indexPath.row]
        nextVC.Pagetitle = MyAssetsArray[indexPath.row].assets_name
        navigationController?.pushViewController(nextVC, animated: true)
    }
}
