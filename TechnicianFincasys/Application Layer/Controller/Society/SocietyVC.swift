//
//  SocietyVC.swift
//  Finca
//
//  Created by anjali on 24/05/19.
//  Copyright © 2019 anjali. All rights reserved.
//

import UIKit
//import EzPopup
import FittedSheets
import Speech

struct ResponseSociety : Codable{
    let message:String! //"message" : "Get Society success.",
    let status:String! //"status" : "200"
    let society:[ModelSociety]!
}

struct ModelSociety:Codable {
    let api_key:String!//" : "bmsapikey",
    let societyUserId:String!//" : "",
    let builder_name:String!//" : "Akki",
    let society_name:String!//" : "Silverwing Society",
    let builder_mobile:String!//" : "9157146041",
    let sub_domain:String!//" : "https:\/\/www.fincasys.com\/",
    let secretary_mobile:String!//" : "9157146041",
    let society_id:String!//" : "48",
    let builder_address:String!//" : "Naroda",
    let secretary_email:String!//" : "ankitrana1056@gmail.com",
    let society_address:String!//" : "1st Floor, Parshwa Tower,\r\nAbove Kotak Mahindra Bank,\r\nS.G
    let socieaty_status:String!//" : null,
    let socieaty_logo:String!//" : "1562061152.png"
    let is_society : Bool!
    let is_firebase : Bool!
}

class SocietyVC: BaseVC {
    @IBOutlet weak var btnsave:UIButton!
    @IBOutlet weak var btnRequestSociety:UIButton!
    @IBOutlet weak var cvData: UICollectionView!
    @IBOutlet weak var bBack: UIButton!
    @IBOutlet weak var bLogin: UIButton!
    @IBOutlet weak var viewNoResult: UIView!
    @IBOutlet weak var tfSearch: UITextField!
    @IBOutlet weak var lbNoData: UILabel!
    var societyArray = [ModelSociety]()
    var selectedSociety : ModelSociety!
    var filterSocietyArray = [ModelSociety](){
        didSet{
            cvData.reloadData()
        }
    }
    let itemCell = "SocietyRegistrationCell"
    var city_id : String! // = ""
    var state_id : String! // = ""
    var country_id : String! // = ""
    var selectIndex : Int!
    var isAddBuilding = false
    
    @IBOutlet weak var viewClear: UIView!
    var languageDictionary:NSDictionary?
    var languageId = ""
    var country_code = ""
    override func viewDidLoad() {
        super.viewDidLoad()
        
        cvData.delegate = self
        cvData.dataSource = self
        let nib = UINib(nibName: itemCell, bundle: nil)
        cvData.register(nib, forCellWithReuseIdentifier: itemCell)
        bLogin.isHidden = true
        doGetSocietes()
        doneButtonOnKeyboard(textField: tfSearch)
        tfSearch.addTarget(self, action: #selector(textField(_:shouldChangeCharactersIn:replacementString:)), for: UIControl.Event.editingChanged)
        tfSearch.delegate = self
        viewNoResult.isHidden = false
        btnRequestSociety.isHidden = true
          viewClear.isHidden = true
        cvData.isScrollEnabled = true
//        bLogin.setTitle(doGetValueLanguage(forKey: "continue").uppercased(), for: .normal)
//        bLogin.setTitle(doGetValueLanguage(forKey: "continue"), for: .normal)
        bLogin.setTitle( "Continue".uppercased(), for: .normal)
        lbNoData.text = "Search society"
        tfSearch.placeholder = "Search society"
        
        btnRequestSociety.setTitle("Request your society", for: .normal)
        
//        if isAddBuilding {
//            bLogin.setTitle(doGetValueLanguageForAddMore(forKey: "Continue").uppercased(), for: .normal)
//            lbNoData.text = doGetValueLanguageForAddMore(forKey: "search_society")
//            tfSearch.placeholder = doGetValueLanguageForAddMore(forKey: "search_society")
//            btnRequestSociety.isHidden = true
//        }
    }
    
    
    func gotoSuggestionMenu(textVoice : [ModelSociety]) {
        if textVoice.count > 0 {
            dismiss(animated: true) {
                self.filterSocietyArray = []
                self.filterSocietyArray = textVoice
                self.viewNoResult.isHidden = true
                self.btnRequestSociety.isHidden = true
                self.cvData.reloadData()
            }
        }
    }
    
    @IBAction func onClickRequestSociety(_ sender:Any)  {
    
      
    }
    @IBAction func onClickConversion(_ sender: Any) {
   
   
    }
    @IBAction func onClickClear(_ sender: Any) {
        bLogin.isHidden = true
        selectIndex = -1
        filterSocietyArray.removeAll()
        cvData.reloadData()
        tfSearch.text = ""
        if tfSearch.text == "" {
           // lbNoData.text = doGetValueLanguage(forKey: "search_society")
            self.viewNoResult.isHidden = false
            btnRequestSociety.isHidden = false
        } else {
            self.viewNoResult.isHidden = true
            btnRequestSociety.isHidden = true
        }
        view.endEditing(true)
        viewClear.isHidden = true
        btnRequestSociety.isHidden = true
        
    }
    
    override func viewWillAppear(_ animated: Bool) {
       
    }
    @objc func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
            if isAddBuilding
            {
                
                selectIndex = nil
                if textField.text == "" {
                    lbNoData.text = "Search society"
                      viewClear.isHidden = true
                } else {
                      viewClear.isHidden = false
                }
                if textField.text!.count >= 3 {
                    filterSocietyArray = textField.text!.isEmpty ? societyArray : societyArray.filter({ (item:ModelSociety) -> Bool in
                        
                        return item.society_name.range(of: textField.text!, options: .caseInsensitive, range: nil, locale: nil) != nil
                    })
                  
                    if textField.text == "" {
                        filterSocietyArray.removeAll()
                        viewNoResult.isHidden = false
                        btnRequestSociety.isHidden = true
                        cvData.reloadData()
                        selectIndex = -1
                        bLogin.isHidden = true
                        //lbNoData.text = "Search Your Society"
                        lbNoData.text = "Search society"
                        
                        if isAddBuilding {
                            lbNoData.text = "Search society"
                        }
                        
                    } else {
                        
                        if textField.text!.count >= 3 && filterSocietyArray.count == 0
                        {
                            btnRequestSociety.isHidden = true
                            lbNoData.text = "No society found"
                        }else{
                            lbNoData.text = "Search society"
                        }
                        lbNoData.text = "No society found"
                        if isAddBuilding {
                            lbNoData.text = "No society found"
                        }
                       // lbNoData.text = "No Society Found"
                        bLogin.isHidden = true
                        
                    }
                    
                    if filterSocietyArray.count == 0 {
                        viewNoResult.isHidden = false
                       // btnRequestSociety.isHidden = false
                        
                    }else {
                        viewNoResult.isHidden = true
                        //btnRequestSociety.isHidden = true
              
                    }
                    cvData.reloadData()
                }else{
                    btnRequestSociety.isHidden = true
                    bLogin.isHidden = true
                    selectIndex = -1
                    filterSocietyArray.removeAll()
                    cvData.reloadData()
                }
                
            }else
            {
                selectIndex = nil
                if textField.text == "" {
                      viewClear.isHidden = true
                } else {
                      viewClear.isHidden = false
                }
                if textField.text!.count >= 3 {
                    filterSocietyArray = textField.text!.isEmpty ? societyArray : societyArray.filter({ (item:ModelSociety) -> Bool in
                        
                        return item.society_name.range(of: textField.text!, options: .caseInsensitive, range: nil, locale: nil) != nil
                    })
                  
                    if textField.text == "" {
                        filterSocietyArray.removeAll()
                        viewNoResult.isHidden = false
                        btnRequestSociety.isHidden = true
                        cvData.reloadData()
                        selectIndex = -1
                        bLogin.isHidden = true
                        //lbNoData.text = "Search Your Society"
                        lbNoData.text = "Search society"
                        
                        if isAddBuilding {
                            lbNoData.text = "Search society"
                        }
                        
                    } else {
                        
                        if textField.text!.count >= 3 && filterSocietyArray.count == 0
                        {
                            btnRequestSociety.isHidden = false
                            lbNoData.text = "No society found"
                        }
                        lbNoData.text = "No society found"
                        if isAddBuilding {
                            lbNoData.text = "No society found"
                        }
                       // lbNoData.text = "No Society Found"
                        bLogin.isHidden = true
                        
                    }
                    if textField.text!.count < 3{
                        viewNoResult.isHidden = false
                    }
                    if filterSocietyArray.count == 0 {
                        viewNoResult.isHidden = false
                        btnRequestSociety.isHidden = false
                    }else {
                        viewNoResult.isHidden = true
                        btnRequestSociety.isHidden = true
              
                    }
                    cvData.reloadData()
                }else{
                    btnRequestSociety.isHidden = true
                    viewNoResult.isHidden = false
                    bLogin.isHidden = true
                    selectIndex = -1
                    filterSocietyArray.removeAll()
                    lbNoData.text = "Search society"
                    cvData.reloadData()
                }
            }
            return true
        }
   
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        return view.endEditing(true)
    }
    func doGetSocietes() {
        showProgress()
        let params = ["key":apiKey(),
                      "getSociety":"getSociety",
                      "country_id":country_id ?? "",
                      "state_id":state_id ?? "",
                      "city_id":city_id ?? ""]
        
        debugPrint("param" , params)
        let requrest = AlamofireSingleTon.sharedInstance
        requrest.requestPostMain(serviceName: ServiceNameConstants.societyList, parameters: params) { (json, error) in
            if json != nil {
                self.hideProgress()
                do {
                    let response = try JSONDecoder().decode(ResponseSociety.self, from:json!)
                    if response.status == "200" {
                    self.societyArray = response.society
                    }else {
                       
                    }
                } catch {
                    debugPrint("parse error")
                }
            }
        }
    }
    
    @IBAction func onClickContinew(_ sender: Any) {
        debugPrint("onclick")
        var multiSocietyArray = [LoginResponse]()
        let langKey = "\(StringConstants.LANGUAGE_ID)\(self.selectedSociety.society_id ?? "0")"
        UserDefaults.standard.setValue(self.languageId, forKey: langKey)
        
        let dataKey = "\(StringConstants.LANGUAGE_DATA)\(self.selectedSociety.society_id ?? "0")"
        UserDefaults.standard.set(languageDictionary, forKey: dataKey)
        
        let vc = storyboard?.instantiateViewController(withIdentifier: "idLoginVC") as! LoginVC
        vc.city_id = self.city_id
        vc.state_id = self.state_id
        vc.country_id = self.country_id
        vc.society_id = selectedSociety.society_id
        vc.society_name = selectedSociety.society_name
        vc.societyDetails = selectedSociety
        vc.country_code = country_code
        UserDefaults.standard.set(selectedSociety.society_name!, forKey: StringConstants.KEY_SOCIATY_NAME)
        UserDefaults.standard.set(selectedSociety.socieaty_logo, forKey: StringConstants.KEY_SOCIATY_LOGO)
        UserDefaults.standard.set(self.selectedSociety.sub_domain, forKey: StringConstants.KEY_BASE_URL)
        UserDefaults.standard.set(self.selectedSociety.api_key, forKey: StringConstants.KEY_API_KEY)
        UserDefaults.standard.set(self.selectedSociety.is_firebase, forKey: StringConstants.KEY_IS_FIREBASE)
        self.navigationController?.pushViewController(vc, animated: true)

    }
    @IBAction func onClickBack(_ sender: Any) {
        doPopBAck()
    }
}
extension  SocietyVC :   UICollectionViewDelegate , UICollectionViewDataSource , UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: itemCell, for: indexPath) as! SocietyRegistrationCell
        
        cell.lbTitle.text = filterSocietyArray[indexPath.row].society_name
        cell.lbDesc.text = filterSocietyArray[indexPath.row].society_address
        cell.viewMain.layer.shadowRadius = 3
        cell.viewMain.layer.shadowOffset = CGSize.zero
        cell.viewMain.shadowOpacity = 0.4
        if selectIndex == indexPath.row{
            cell.viewMain.backgroundColor = ColorConstant.primaryColor
            cell.lbTitle.textColor = #colorLiteral(red: 1.0, green: 1.0, blue: 1.0, alpha: 1.0)
            cell.lbDesc.textColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
            cell.lbTitle.font = .boldSystemFont(ofSize: 15)
            bLogin.isHidden = false
        } else {
            cell.lbTitle.textColor = #colorLiteral(red: 0, green: 0, blue: 0, alpha: 1)
            cell.lbDesc.textColor = #colorLiteral(red: 0, green: 0, blue: 0, alpha: 1)
            cell.lbTitle.font = .boldSystemFont(ofSize: 15)
            cell.viewMain.backgroundColor = UIColor.white
        }
        return  cell
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return self.filterSocietyArray.count
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let yourWidth = collectionView.bounds.width
        return CGSize(width: yourWidth-3, height: 100)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
     
        selectIndex = indexPath.row
        collectionView.reloadData()
//        debugPrint(filterSocietyArray[indexPath.row])
        bLogin.isHidden = false
        bLogin.isEnabled = true
        selectedSociety = filterSocietyArray[indexPath.row]
        self.view.endEditing(true)
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumLineSpacingForSectionAt section: Int) -> CGFloat {
        return 2
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, minimumInteritemSpacingForSectionAt section: Int) -> CGFloat {
        return 2
    }
}
//extension SocietyVC: AppDialogDelegate{
//    func btnAgreeClicked(dialogType: DialogStyle,tag : Int) {
//        if dialogType == .Add{
//            self.dismiss(animated: true, completion: nil)
//        }
//    }
//}
