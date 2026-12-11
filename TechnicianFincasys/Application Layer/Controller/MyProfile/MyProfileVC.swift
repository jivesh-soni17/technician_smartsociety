//
//  MyProfileVC.swift
//  TechnicianFincasys
//
//  Created by Amit Gohel on 30/10/21.
//

import UIKit

class MyProfileVC: BaseVC {

    @IBOutlet weak var bottomConstarinlabel: NSLayoutConstraint!
    @IBOutlet weak var topConstrainLabel: NSLayoutConstraint!
    @IBOutlet weak var HeightDeleteAccount: NSLayoutConstraint!
    @IBOutlet weak var viewDeleteAccount: UIView!
    @IBOutlet weak var imgProfile: UIImageView!
    @IBOutlet weak var lblTechName: UILabel!
    @IBOutlet weak var CvCate: UICollectionView!
    @IBOutlet weak var lblTechMobile: UILabel!
    var imgurl = ""
    var complainCategory = [ComplainCategroyModel]()
    var context : HomeVC!
    var navtohome : (()->())?
    let itemCell = "CategoryCell"
    override func viewDidLoad() {
        super.viewDidLoad()
        
        if doGetLocalDataUser().emp_mobile == "9737564998"
        {
            self.viewDeleteAccount.isHidden = false
            self.HeightDeleteAccount.constant = 40
            self.topConstrainLabel.constant = 20
            self.bottomConstarinlabel.constant = 10
        }
        else{
            self.viewDeleteAccount.isHidden = true
            self.HeightDeleteAccount.constant = 0
            self.topConstrainLabel.constant = 0
            self.bottomConstarinlabel.constant = 0
        }
        
        let nib = UINib(nibName: itemCell, bundle: nil)
        CvCate.register(nib, forCellWithReuseIdentifier: itemCell)
        CvCate.delegate = self
        CvCate.dataSource = self
       
        lblTechName.text = doGetLocalDataUser().emp_name
        lblTechMobile.text = doGetLocalDataUser().emp_mobile
     
        Utils.setImageFromUrl(imageView: imgProfile, urlString: imgurl)
    }
    @IBAction func onClickBack(_ sender: Any) {
        doPopBAck()
    }
    
    @IBAction func onClickLogout(_ sender: Any) {
        self.doCallLogout()
    }
    
    @IBAction func btnDeleteAccount(_ sender: Any) {
        
        
        let alert = UIAlertController(title: "", message: "Are you sure you want Delete this account ?", preferredStyle: .alert)
        alert.addAction(UIAlertAction(title:  "Yes", style: .default, handler: { action in
            UserDefaults.standard.setValue(nil, forKey: StringConstants.KEY_LOGIN_DATA)
            UserDefaults.standard.set("Yes", forKey: "AccountDeleted")
            UserDefaults.standard.setValue(nil, forKey: StringConstants.KEY_LOGIN_DATA)
            self.navtohome!()
            // self.onClickDone()
        }))
        alert.addAction(UIAlertAction(title:  "No", style: .default, handler: { action in
            UserDefaults.standard.set("No", forKey: "AccountDeleted")
            // self.onClickDone()
        }))
        self.present(alert, animated: true)
        
    }
    func doCallLogout(){
        self.showProgress()
        let params = ["key":ServiceNameConstants.API_KEY,
                      "user_logout":"user_logout",
                      "country_code":doGetLocalDataUser().country_code!,
                      "emp_id":doGetLocalDataUser().emp_id!,
                      "user_mobile":doGetLocalDataUser().emp_mobile!]
        // getComplain
        debugPrint("param" , params)
        
        let request = AlamofireSingleTon.sharedInstance
        
        request.requestPost(serviceName: ServiceNameConstants.complainController, parameters: params) { (json, error) in
            self.hideProgress()
            
            if json != nil {
                
                do {
                    
                    let response = try JSONDecoder().decode(ComplainResponse.self, from:json!)
                    if response.status == "200" {
                        
                        UserDefaults.standard.setValue(nil, forKey: StringConstants.KEY_LOGIN_DATA)
                        self.navtohome!()
                    }
                    if response.status == "201"{
                        return
                    }
                    debugPrint(json as Any)
                } catch {
                    debugPrint("parse error")
                }
            }
        }
    }
}
extension MyProfileVC : UICollectionViewDelegate,UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
  
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return complainCategory.count
    }
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let data = complainCategory[indexPath.row]
        let cellWithoutAudio = CvCate.dequeueReusableCell(withReuseIdentifier: itemCell, for: indexPath)as! CategoryCell
        cellWithoutAudio.lblCategory.text = data.category_name
        return cellWithoutAudio
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        return 8
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        return 8
    }
}

