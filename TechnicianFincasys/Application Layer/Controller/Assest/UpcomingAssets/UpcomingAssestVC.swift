//
//  UpcomingAssestVC.swift
//  TechnicianFincasys
//
//  Created by CHPL 2 on 14/07/22.
//

import UIKit

class UpcomingAssestVC: BaseVC {
    @IBOutlet weak var VwNoData: UIView!
    @IBOutlet weak var CvUpcoming: UICollectionView!
    let itemCell = "UpcomingCell"
    var UpAssetsArray = [MaintenanceModel]()
    var SchAssetsArray = [scheduleModel]()
    var count = 0
    var height = 0.0
    var screenWidth = 0.0
    override func viewDidLoad() {
        super.viewDidLoad()
        VwNoData.isHidden = true
        doCallGetAssetsMaintanceApi()
        CvUpcoming.delegate = self
        CvUpcoming.dataSource = self
        let centerNib = UINib(nibName: itemCell, bundle: nil)
        CvUpcoming.register(centerNib, forCellWithReuseIdentifier: itemCell)
        
    }
    
    @IBAction func onClickBack(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    func doCallGetAssetsMaintanceApi(){
        self.showProgress()
        let params = ["key":ServiceNameConstants.API_KEY,
                      "getAssetsMaintance":"getAssetsMaintance",
                      "society_id":doGetLocalDataUser().society_id!,
                      "emp_id":doGetLocalDataUser().emp_id!]
       
        debugPrint("param" , params)
        let request = AlamofireSingleTon.sharedInstance
        request.requestPost(serviceName: ServiceNameConstants.assetscontroller, parameters: params) { (json, error) in
            self.refreshControl.endRefreshing()
            self.hideProgress()
            
            if json != nil {
                
                do {
                    
                    let response = try JSONDecoder().decode(MaintenanceUpcomingModel.self, from:json!)
                    if response.status == "200" {
                        self.UpAssetsArray = response.maintenance
                        if response.maintenance.count == 0 {
                            self.VwNoData.isHidden = false
                        }
                        self.SchAssetsArray = self.UpAssetsArray[0].schedule
                        self.CvUpcoming.reloadData()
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

extension UpcomingAssestVC : UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
   
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return UpAssetsArray.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
       
            let data = UpAssetsArray[indexPath.row]
            let cellWithoutAudio = CvUpcoming.dequeueReusableCell(withReuseIdentifier: itemCell, for: indexPath)as! UpcomingCell
            Utils.setImageFromUrl(imageView: cellWithoutAudio.imgAssest, urlString: data.assets_file)
            cellWithoutAudio.lblLocation.text = data.assets_location
            cellWithoutAudio.lblNameAssest.text = data.assets_name
            cellWithoutAudio.lblTypeAssest.text = data.assets_category
            cellWithoutAudio.lblCompanyAssest.text = data.assets_brand_name
            cellWithoutAudio.scheduleArray = data.schedule
            cellWithoutAudio.tbvMaintenance.reloadData()
            if data.schedule.count == 0 {
                cellWithoutAudio.lblMaintain.isHidden = true
                cellWithoutAudio.vwSeprate.isHidden = true
            }
            return cellWithoutAudio
        
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        if UpAssetsArray[indexPath.row].schedule.count == 0{
            screenWidth = Double(330)
        }else{
           screenWidth = Double(300 + UpAssetsArray[indexPath.row].schedule.count * 230)
        }
           return CGSize(width: collectionView.frame.width, height: screenWidth)
       }
}

