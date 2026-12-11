//
//  LoginVC.swift
//  Finca
//
//  Created by anjali on 24/05/19.
//  Copyright © 2019 anjali. All rights reserved.
//

import UIKit
import SkyFloatingLabelTextField
import FirebaseAuth
//import EzPopup
class LoginVC: BaseVC {
    
    @IBOutlet weak var viewSelectsocity: UIView!
    var iscomefrom = ""
    @IBOutlet weak var btnCheckMark:UIButton!
    @IBOutlet weak var viewBack: UIView!
    @IBOutlet weak var lblTermsAndCondition: UILabel!
    @IBOutlet weak var lblSignUp: UILabel!
    @IBOutlet weak var LoginButtonParentVie: UIView!
    var countryList = CountryList()
    @IBOutlet weak var ivLogo: UIImageView!
    @IBOutlet weak var ivPassword: UIImageView!
    @IBOutlet weak var tfMobile: UITextField!
    @IBOutlet weak var tfPassword: UITextField!
    @IBOutlet weak var lblCountryNameCode: UILabel!
    @IBOutlet weak var heightPasswordView: NSLayoutConstraint!
    @IBOutlet weak var viewPassword: UIView!
    @IBOutlet weak var bForgot: UIButton!
    @IBOutlet weak var lbNameSocity: UILabel!
    @IBOutlet weak var imgvwCheckMark:UIImageView!
    
    @IBOutlet weak var lbWelcome: UILabel!
    @IBOutlet weak var lbSelectSoceity: UILabel!
    @IBOutlet weak var lbDontAcc: UILabel!
    
    @IBOutlet weak var lbByContinue: UILabel!
    @IBOutlet weak var bContinue: UIButton!
    var society_id:String!
    var society_name:String!
    var iconClick = true
    var city_id : String! // = ""
    var state_id : String! // = ""
    var country_id : String! // = ""
    var countryName = "India"
    var countryCode = "Ind"
   // var phoneCode = ""
    var societyDetails : ModelSociety!
    var gradient : CAGradientLayer!
    var FlagCheckmark = false
    private let request = AlamofireSingleTon.sharedInstance
    var country_code = ""
    var is_Firebase = Bool()
    override func viewDidLoad() {
        super.viewDidLoad()
        
        if iscomefrom == "login"
        {
            self.viewSelectsocity.isHidden = true
            
        }
        else{
            self.viewSelectsocity.isHidden = false
        }
        
        countryList.delegate = self
        doneButtonOnKeyboard(textField: tfMobile)
        //lblSignUp.underline()
        tfMobile.delegate = self
        hideKeyBoardHideOutSideTouch()
        imgvwCheckMark.image = UIImage(named: "check_box")
        imgvwCheckMark.setImageColor(color: ColorConstant.primaryColor)
        setDefultCountry()
        
        bContinue.setTitle("Continue".uppercased(), for: .normal)
        tfMobile.placeholder = "Enter your mobile number"
//        lbSelectSoceity.text = doGetValueLanguage(forKey: "select_other_society")
        lbDontAcc.text = doGetValueLanguage(forKey: "don_t_have_an_account")
        lblSignUp.text = doGetValueLanguage(forKey: "register_now")
       
        lbByContinue.text = doGetValueLanguage(forKey: "i_agree_to_fincasys")
        lblTermsAndCondition.text = doGetValueLanguage(forKey: "terms_conditions_privacy")
        debugPrint(society_name ?? "")
        lbNameSocity.text = "\(doGetValueLanguage(forKey: "welcome_to")) \(society_name ?? "")"
        lblCountryNameCode.text = country_code
       // doCheckLanguageModify()
        //doGetLanguageData()
    }
    func setDefultCountry(){
        let localRegion =  Locale.current.regionCode
        let count = Countries()
        for item in count.countries {
            if item.countryCode == localRegion{
                lblCountryNameCode.text = "\(item.flag) (\(item.countryCode)) +\(item.phoneExtension)"
                self.countryName = item.name!
                self.countryCode = item.countryCode
                self.country_code =  "+\(item.phoneExtension)"
                break
            }
        }
    }
    @IBAction func onClickBack(_ sender: Any) {
        doPopBAck()
    }
    @IBAction func btnSelectOtherSociety(_ sender: UIButton) {
        self.navigationController?.popViewController(animated: true)
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        setNeedsStatusBarAppearanceUpdate()
        viewBack.layer.maskedCorners = [.layerMinXMinYCorner]
    }
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
    }
    override var prefersStatusBarHidden: Bool {
        return true
    }
    func addGradient(viewMain:UIView!,color:[CGColor]){
        gradient = CAGradientLayer()
        gradient.frame = CGRect(origin: CGPoint.zero, size: viewMain.bounds.size)
        gradient.colors = color
        gradient.startPoint = CGPoint(x: 0, y: 0.5)
        gradient.endPoint = CGPoint(x: 1, y: 0.5)
        gradient.cornerRadius = viewMain.bounds.height/2
        viewMain.layer.insertSublayer(gradient, at: 0)
    }
    @IBAction func ClickCheckMark(_ sender: UIButton) {
        sender.isSelected = !(sender.isSelected)
        debugPrint(sender.isSelected)
        
        if sender.isSelected == true
        {
            imgvwCheckMark.image = UIImage(named: "check_box_uncheck") // check_box_uncheck
            imgvwCheckMark.setImageColor(color: ColorConstant.primaryColor)
        }else
        {
            imgvwCheckMark.image = UIImage(named: "check_box") // check_box
            imgvwCheckMark.setImageColor(color: ColorConstant.primaryColor)
        }
    }
    @IBAction func btnSelectCountry(_ sender: Any) {
           let navController = UINavigationController(rootViewController: countryList)
           self.present(navController, animated: true, completion: nil)
    }
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        return view.endEditing(true)
    }
    @IBAction func onClickLogin(_ sender: Any) {
        if validate() {
            if tfMobile.text == "9737564998"
            {
                    if UserDefaults.standard.value(forKey: "AccountDeleted") != nil{
                        if UserDefaults.standard.value(forKey: "AccountDeleted") as! String == "Yes"
                        {
                            toast(message: "Your Account is Deactive", type: .Faliure)
                            return
                            
                        }else{
                            society_id = "1"
                            country_id = "101"
                            state_id = ""
                            city_id = ""
                            
                            UserDefaults.standard.set("https://smart.mysmartsociety.app/demo/", forKey: StringConstants.KEY_BASE_URL)
                            UserDefaults.standard.set("smartapikey", forKey: StringConstants.KEY_API_KEY)
                            UserDefaults.standard.set("Smart Soceity", forKey: StringConstants.KEY_SOCIATY_NAME)
                            UserDefaults.standard.set("101", forKey: StringConstants.COUNTRYID)
                            
                                                       
                        }
                        
                    }
                society_id = "1"
                country_id = "101"
                state_id = ""
                city_id = ""
                
                UserDefaults.standard.set("https://smart.mysmartsociety.app/demo/", forKey: StringConstants.KEY_BASE_URL)
                UserDefaults.standard.set("smartapikey", forKey: StringConstants.KEY_API_KEY)
                UserDefaults.standard.set("Smart Soceity", forKey: StringConstants.KEY_SOCIATY_NAME)
                UserDefaults.standard.set("101", forKey: StringConstants.COUNTRYID)
                }
              
            doSendOtp()
        }
    }
    @IBAction func onClickBAck(_ sender: Any) {
        doPopBAck()
    }
    @IBAction func onClickPasswordShow(_ sender: Any) {
        
        if(iconClick == true) {
            tfPassword.isSecureTextEntry = false
            ivPassword.image = UIImage(named: "visibility_black")
            ivPassword.setImageColor(color: UIColor.white)
            
        } else {
            tfPassword.isSecureTextEntry = true
            ivPassword.image = UIImage(named: "visibility_off")
            ivPassword.setImageColor(color: UIColor.white)
            
        }
        iconClick = !iconClick
    }
    @IBAction func onClickRegister(_ sender: Any) {
    }
    func doForgotPassword() {
        
        showProgress()
       // let device_token = UserDefaults.standard.string(forKey: ConstantString.KEY_DEVICE_TOKEN)
        let params = ["key":societyDetails.api_key!,
                      "user_login":"user_login",
                      "user_mobile":tfMobile.text!,
                      "society_id": self.society_id!,
                      "country_code":self.countryCode]
        
        debugPrint("param" , params)
       
        request.requestPost(serviceName: ServiceNameConstants.forgotPassword, parameters: params) { (json, error) in
            
            if json != nil {
                self.hideProgress()
                do {
                    let response = try JSONDecoder().decode(CommonResponse.self, from:json!)
                    
                    if response.status == "200" {
                        self.showAlertMessage(title: "", msg: response.message)
                    }else {
                        self.showAlertMessage(title: "Alert", msg: response.message)
                    }
                } catch {
                    debugPrint("parse error",error as Any)
                    
                }
            }
        }
    }
    @IBAction func onClickTerms(_ sender: Any) {

    }
    func validate() -> Bool {
        var validate = true
        debugPrint("validate")
      
        if (tfMobile.text?.isEmptyOrWhitespace())! || tfMobile.text!.count < 8 {
            showAlertMessage(title: "", msg: doGetValueLanguage(forKey: "please_enter_valid_mobile_number"))
            validate = false
        }
        
        if (btnCheckMark.isSelected) {
            showAlertMessage(title: "", msg: doGetValueLanguage(forKey: "please_agree_to_are_user_policy_to_continue"))
            validate = false
        }
        
        
//        if !(btnCheckMark.isSelected) {
//                   showAlertMessage(title: "", msg: "Please accept Terms & Conditions.")
//               }
        return validate
        
    }
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        if textField == tfMobile {
            let maxLength = 15
            let currentString: NSString = textField.text! as NSString
            let newString: NSString =
                currentString.replacingCharacters(in: range, with: string) as NSString
            return newString.length <= maxLength
        }
        return true
    }
    func doRequestFirebaseOTP(isFirebase: Bool) {
           Auth.auth().languageCode = "en"
           let phoneNumber = "\(country_code) \(tfMobile.text!)"
           
           PhoneAuthProvider.provider().verifyPhoneNumber(phoneNumber, uiDelegate: nil) { [self] verificationId, error in
               if error != nil {
                   return
               }
                   
               if verificationId != "" {
                   UserDefaults.standard.set(verificationId, forKey: StringConstants.KEY_FB_AUTH_VERIFICATION_ID)
                   self.showOtpDailog(isFirebase: isFirebase)
               }
               else {
                   self.showAlertMessage(title: "", msg: "Please try again later.")
               }
           }
       }
    func showOtpDailog(isFirebase: Bool) {
        let vc = self.storyboard?.instantiateViewController(withIdentifier: "idDailogOTPVC") as! DailogOTPVC
        vc.pushClossure = {
            let vc = self.storyboard?.instantiateViewController(withIdentifier: "idHomeVC") as! HomeVC
            vc.modalPresentationStyle = .fullScreen
                self.navigationController?.pushViewController(vc, animated: true)
        }
        vc.isFirebase = is_Firebase
        vc.mobile = tfMobile.text!
        vc.society_id = society_id
        vc.country_id  = country_id
        //vc.VoiceCallObj = call
        vc.state_id  = state_id
        vc.city_id  = city_id
        vc.countrycode = self.country_code
        vc.countryName = self.countryName
        vc.context = self
        vc.modalPresentationStyle = .overFullScreen
        present(vc, animated: true)
    }
   private func doSendOtp() {
        showProgress()
    debugPrint(UserDefaults.standard.value(forKey: StringConstants.NEW_API_KEY) ??
    "")
        let IsFirebase = UserDefaults.standard.bool(forKey: StringConstants.KEY_IS_FIREBASE)
        debugPrint(IsFirebase)
    
    let apiNewKey : String = UserDefaults.standard.value(forKey: StringConstants.KEY_API_KEY) as! String
    let params = ["key":apiNewKey,
                      "technicianLogin":"technicianLogin",
                      "emp_mobile":tfMobile.text!,
                      "society_id":self.society_id!,
                      "language_id":doGetLanguageId(),
                      "country_code":country_code,
                      "isFirebase":"\(IsFirebase)"]

        debugPrint("param" , params)
     
        
        request.requestPost(serviceName: ServiceNameConstants.otp_controller, parameters: params) { (json, error) in
            
            if json != nil {
                self.hideProgress()
                do {
                    let loginResponse = try JSONDecoder().decode(CommonResponse.self, from:json!)
                  
                    if loginResponse.status == "200" {
                        self.toast(message: loginResponse.message, type: .Success)
                        self.is_Firebase = loginResponse.is_firebase
                        if loginResponse.is_firebase == true {
                            self.doRequestFirebaseOTP(isFirebase: IsFirebase)
                        }else {
                            self.showOtpDailog(isFirebase: IsFirebase)
                        }
                    }else {
                      
                        self.showAlertMessage(title: "Alert", msg: loginResponse.message)
                    }
                } catch {
                    debugPrint("parse error",error as Any)
                }
            }
        }
    }
}
extension LoginVC : CountryListDelegate {
    func selectedCountry(country: Country) {
        lblCountryNameCode.text = "\(country.flag!) +\(country.phoneExtension)"
        lblCountryNameCode.text = "+\(country.phoneExtension)"
        self.countryName = country.name!
        self.countryCode = country.countryCode
        self.country_code = "+\(country.phoneExtension)"
        UserDefaults.standard.setValue(self.country_code, forKey: "CountryCode")
        UserDefaults.standard.synchronize()
    }
    func selectedAltCountry(country: Country) {
       
    }
}
struct ResponseLanguageModify : Codable{
    var  is_language_re_downlaod : Bool? //": true,
    var  message : String? //": "Success",
    var  status : String? //": "200"
}
