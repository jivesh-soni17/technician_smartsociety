//
//  SplashVC.swift
//  TechnicianFincasys
//
//  Created by Amit Gohel on 25/10/21.
//

import UIKit
import EzPopup
class SplashVC: BaseVC {
    var versionArr : CheckVersionResspon!
    var appVersion = ""
    var societyArray = [ModelSociety]()
    var selectedSociety : ModelSociety!
    
    @IBOutlet weak var lblVersion: UILabel!
    override func viewDidLoad() {
        super.viewDidLoad()
        
        appVersion = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as! String
        checkVersion()
            
        lblVersion.text = "V. \(appVersion)"
        let appVersion = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String
        lblVersion.text = appVersion
        
    }
    
    func checkVersion() {
        let date = Date()
        let formatter = DateFormatter()
        formatter.dateFormat = "dd.MM.yyyy"
        var result = formatter.string(from: date)
        let Newdate = String()
        UserDefaults.standard.setValue(Newdate, forKey: "date")
        UserDefaults.standard.synchronize()
        
        if result != Newdate {
            
            let params = ["version_app":"1",
                          "getVersion":"getVersion",
                          "mobile_app":"2"]
            debugPrint("param" , params)
            
            let requrest = AlamofireSingleTon.sharedInstance
            requrest.requestPostMain(serviceName: ServiceNameConstants.version_controller, parameters: params) { (json, error) in
                
                if json != nil {
                    //  self.hideProgress()
                    debugPrint(json as Any)
                    do {
                        let response = try JSONDecoder().decode(CheckVersionResspon.self, from:json!)
                        if response.status == "200" {
                            UserDefaults.standard.set(true,forKey: "MultiUnitApiCall")
                            UserDefaults.standard.set(response.backBanner, forKey: StringConstants.KEY_BACKGROUND_IMAGE)
                           // let version = Int(response.versionCode!)!

                            self.versionArr = response
//                            if response.versionName > self.appVersion{
//                                self.dialogUpdate()
//                            }else{
                                debugPrint("Your app is upto date")
                                DispatchQueue.main.asyncAfter(deadline: .now() + 1){
                                    if UserDefaults.standard.object(forKey: StringConstants.KEY_LOGIN_DATA) != nil{
                                        Utils.setHomeRootLocation()
                                    }else{
                                        
                                        self.doGetSocietes()
                                       
                                    
                                    }
                                //}
                            }
                        } else {
                            self.toast(message: response.message, type: .Faliure)
                        }
                    } catch {
                        debugPrint("parse error",error as Any)
                    }
                } else {
                    debugPrint("error",error as Any)
                }
            }
        } else {
            let date = Date()
            let formatter = DateFormatter()
            formatter.dateFormat = "dd.MM.yyyy"
            result = formatter.string(from: date)
            UserDefaults.standard.setValue(result, forKey: "date")
            UserDefaults.standard.synchronize()
        }
    }
    
    
    func doGetSocietes() {
        showProgress()
        let params = ["key":apiKey(),
                      "getSociety":"getSociety",
                      "country_id": "",
                      "state_id": "",
                      "city_id":""]
        
        debugPrint("param" , params)
        let requrest = AlamofireSingleTon.sharedInstance
        requrest.requestPostMain(serviceName: ServiceNameConstants.societyList, parameters: params) { (json, error) in
            if json != nil {
                self.hideProgress()
                do {
                    let response = try JSONDecoder().decode(ResponseSociety.self, from:json!)
                    if response.status == "200" {
                    self.societyArray = response.society
                      
                                if  self.societyArray.count == 1
                                {
                                    
                                    self.selectedSociety = self.societyArray[0]
                                    
                                    let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle: nil)
                                    let vc = storyBoard.instantiateViewController(withIdentifier: "idLoginVC") as! LoginVC
                                    vc.iscomefrom = "login"
                                    vc.city_id = ""
                                    vc.state_id = ""
                                    vc.country_id = ""
                                    vc.society_id = self.selectedSociety.society_id
                                    vc.society_name = self.selectedSociety.society_name
                                    vc.societyDetails = self.selectedSociety
                                    vc.country_code = ""
                                    UserDefaults.standard.set(self.selectedSociety.society_name!, forKey: StringConstants.KEY_SOCIATY_NAME)
                                    UserDefaults.standard.set(self.selectedSociety.socieaty_logo, forKey: StringConstants.KEY_SOCIATY_LOGO)
                                    UserDefaults.standard.set(self.selectedSociety.sub_domain, forKey: StringConstants.KEY_BASE_URL)
                                    UserDefaults.standard.set(self.selectedSociety.api_key, forKey: StringConstants.KEY_API_KEY)
                                    UserDefaults.standard.set(self.selectedSociety.is_firebase, forKey: StringConstants.KEY_IS_FIREBASE)
                                    Utils.setRootViewController(vc)
                                    
                                    
                                }
                                else{
                                    let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle: nil)
                                    let vc = storyBoard.instantiateViewController(withIdentifier: "idSocietyVC") as! SocietyVC
                                    vc.isAddBuilding = false
                                    vc.city_id = ""
                                    vc.state_id = ""
                                    vc.country_id = ""
                                    vc.languageId = self.doGetLanguageId()
                                    vc.country_code = ""
                                    self.navigationController?.pushViewController(vc, animated: true)
                                }
                        
                    }else {
                       
                    }
                } catch {
                    debugPrint("parse error")
                }
            }
        }
    }
    
    func dialogUpdate(){
        let containerBounds = view.window?.windowScene?.screen.bounds ?? view.bounds
        let screenwidth = containerBounds.width
        let screenheight = containerBounds.height
                       let nextVC = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: "idDialogUpdateVC") as! DialogUpdateVC
               
                       nextVC.context = self
                       nextVC.versionName = versionArr?.versionNameView ?? ""
                       let popupVC = PopupViewController(contentController: nextVC, popupWidth: screenwidth - 10
                           , popupHeight: screenheight
                       )
                       popupVC.backgroundAlpha = 0.8
                       popupVC.backgroundColor = .black
                       popupVC.shadowEnabled = true
                       popupVC.canTapOutsideToDismiss = false
                       present(popupVC, animated: true)
        
    }
}
