//
//  DailogOTPVC.swift
//  Finca
//
//  Created by anjali on 30/09/19.
//  Copyright © 2019 anjali. All rights reserved.
//

import UIKit
import SkyFloatingLabelTextField
import FirebaseAuth
struct LoginResponseNew : Codable {
    let emp_mobile : String? // "7984910005",
    let message : String? // "Login Successfully",
    let status : String? // "200",
    let emp_address : String? // "DANILIMDA",
    let emp_email : String? // "ajitmauray@gmail.com",
    let secretary_email : String? // "asif@silveriwingteam.com",
    let emp_profile : String? // "https:\/\/dev.fincasys.com\/img\/emp\/user.png",
    let country_id : String? // "101",
    let society_id : String? // "203",
    let country_code : String? // "+91",
    let socieaty_logo : String? // "https:\/\/dev.fincasys.com\/img\/society\/1440239851_logo.jpg",
    let secretary_mobile : String? // "9737564998",
    let emp_date_of_joing : String? // "",
    let emp_name : String? // "amit",
    let emp_id : String? // "19",
    let society_address : String? // "Parshwa Tower, Above Kotak Mahindra Bank, SG Highway, Bodakdev",
    let society_name : String? // "Fincasys Developer",
    let emp_sallary : String? // "0"
}
class DailogOTPVC: BaseVC {
    
    var VoiceCallObj = Bool()
    @IBOutlet weak var tfNumberOne: UITextField!
    @IBOutlet weak var tfNumberTwo: UITextField!
    @IBOutlet weak var tfNumberThree: UITextField!
    @IBOutlet weak var tfNumberFour: UITextField!
    
    @IBOutlet weak var lbNumber: UILabel!
    @IBOutlet weak var lbCount: UILabel!
    
    @IBOutlet weak var viewResendOtp: UIStackView!
    @IBOutlet weak var bResend: UIButton!
    @IBOutlet var lblOptBox: [SkyFloatingLabelTextField]!
    
    @IBOutlet weak var lbCountryCode: UILabel!
    
    @IBOutlet weak var lbOtpVerification: UILabel!
    @IBOutlet weak var lbEnterOtp: UILabel!
   // @IBOutlet weak var lbOR: UILabel!
    @IBOutlet weak var lbORSecond: UILabel!
   
    @IBOutlet weak var bSendEmail: UIButton!
    @IBOutlet weak var bCall: UIButton!
    
    @IBOutlet weak var bCancel: UIButton!
    @IBOutlet weak var bVerify: UIButton!
   
    var mobile:String!
    
    var society_id:String!
    
    var country_id : String!
    var state_id : String!
    var city_id : String!
    var context : LoginVC!
    var count = 0
    var otp = ""
    var countrycode = ""
    var countryName = ""
    var isFirebase = Bool()
    var pushClossure : (()->())?
    override func viewDidLoad() {
        super.viewDidLoad()
        
        
        lblOptBox[0].addTarget(self, action: #selector(self.textFieldDidChangeOne(_:)), for: .editingChanged)
        lblOptBox[0].becomeFirstResponder()

        lblOptBox[0].textAlignment = .center
        lblOptBox[1].textAlignment = .center
        lblOptBox[2].textAlignment = .center
        lblOptBox[3].textAlignment = .center
        lblOptBox[4].textAlignment = .center
        lblOptBox[5].textAlignment = .center
       
        doneButtonOnKeyboard(textField: lblOptBox[0])
        doneButtonOnKeyboard(textField: lblOptBox[1])
        doneButtonOnKeyboard(textField: lblOptBox[2])
        doneButtonOnKeyboard(textField: lblOptBox[3])
        doneButtonOnKeyboard(textField: lblOptBox[4])
        doneButtonOnKeyboard(textField: lblOptBox[5])
        
        lblOptBox[0].delegate = self
        lblOptBox[1].delegate = self
        lblOptBox[2].delegate = self
        lblOptBox[3].delegate = self
        lblOptBox[4].delegate = self
        lblOptBox[5].delegate = self
        
        doUnbleSend()
        lbCountryCode.text = "\(countrycode)"
        
        if countrycode != "+91" {
            bCall.isHidden = true
            lbORSecond.isHidden = true
        }
        
        if #available(iOS 12.0, *) {
            lblOptBox[0].textContentType = .oneTimeCode
//            lblOptBox[1].textContentType = .oneTimeCode
//            lblOptBox[2].textContentType = .oneTimeCode
//            lblOptBox[3].textContentType = .oneTimeCode
        } else {
            // Fallback on earlier versions
        }
        
        Timer.scheduledTimer(timeInterval: 1, target: self, selector: #selector(update), userInfo: nil, repeats: true)
        lbNumber.text = mobile
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillShow), name: UIResponder.keyboardWillShowNotification, object: nil)
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillHide), name: UIResponder.keyboardWillHideNotification, object: nil)
        
        
        setUI()
    }
    func setUI() {
        lbOtpVerification.text = "otp verification"
        lbEnterOtp.text = "please enter OTP below"
        
       // lbOR.text = doGetValueLanguage(forKey: "or")
        lbORSecond.text =  "or"
        bResend.setTitle("resend code", for: .normal)
        bCall.setTitle("call for OTP", for: .normal)
        bSendEmail.setTitle("email for OTP", for: .normal)
        bCancel.setTitle("cancel", for: .normal)
        bVerify.setTitle("verify", for: .normal)
        
        
    }
    @objc func textFieldDidChangeOne(_ textField: UITextField) {
        if #available(iOS 12.0, *) {
            if textField.textContentType == UITextContentType.oneTimeCode{
                //here split the text to your four text fields
                if let otpCode = textField.text, otpCode.count > 5{
                    lblOptBox[0].text = String(otpCode[otpCode.index(otpCode.startIndex, offsetBy: 0)])
                    lblOptBox[1].text = String(otpCode[otpCode.index(otpCode.startIndex, offsetBy: 1)])
                    lblOptBox[2].text = String(otpCode[otpCode.index(otpCode.startIndex, offsetBy: 2)])
                    lblOptBox[3].text = String(otpCode[otpCode.index(otpCode.startIndex, offsetBy: 3)])
                    lblOptBox[4].text = String(otpCode[otpCode.index(otpCode.startIndex, offsetBy: 4)])
                    lblOptBox[5].text = String(otpCode[otpCode.index(otpCode.startIndex, offsetBy: 5)])
                }
            }
         }
      }
    
    @objc func keyboardWillShow(notification: NSNotification) {
        if self.view.frame.origin.y == 0 {
            self.view.frame.origin.y -= 100
        }
    }
    
    @objc func keyboardWillHide(notification: NSNotification) {
        if self.view.frame.origin.y != 0 {
            self.view.frame.origin.y = 0
        }
    }
    
    override func doneClickKeyboard() {
        view.endEditing(true)
    }
    
    @objc func update() {
        if(count > 0) {
            count = count - 1
            lbCount.text =  "00:" + String(format: "%02d", count)
        }else {
            lbCount.text =  "00:00"
            viewResendOtp.isHidden = false
//            heightButtonResend.constant = 30
            
        }
    }
    
    func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        debugPrint("opt stsring = \(string)")
//
//        let maxLength = 1
//        let currentString: NSString = textField.text! as NSString
//        let newString: NSString =
//            currentString.replacingCharacters(in: range, with: string) as NSString
//        return newString.length <= maxLength
        if (string.count == 1){
                  if textField == lblOptBox[0] {
                    lblOptBox[1].becomeFirstResponder()
                  }
                  if textField == lblOptBox[1] {
                    lblOptBox[2].becomeFirstResponder()
                  }
                  if textField == lblOptBox[2] {
                    lblOptBox[3].becomeFirstResponder()
                  }
            if textField == lblOptBox[3] {
              lblOptBox[4].becomeFirstResponder()
            }
            if textField == lblOptBox[4] {
              lblOptBox[5].becomeFirstResponder()
            }
                  if textField ==  lblOptBox[5] {
                    lblOptBox[5].resignFirstResponder()
                      textField.text? = string
                       //APICall Verify OTP
                      Timer.scheduledTimer(timeInterval: 0.1, target: self, selector: #selector(self.callApi), userInfo: nil, repeats: false)
                  }
                  textField.text? = string
                  return false
              }else{
                  if textField == lblOptBox[0] {
                    lblOptBox[0].becomeFirstResponder()
                  }
                  if textField == lblOptBox[1] {
                    lblOptBox[0].becomeFirstResponder()
                  }
                  if textField == lblOptBox[2] {
                    lblOptBox[1].becomeFirstResponder()
                  }
                  if textField == lblOptBox[3] {
                    lblOptBox[2].becomeFirstResponder()
                  }
                if textField == lblOptBox[4] {
                  lblOptBox[3].becomeFirstResponder()
                }
                if textField == lblOptBox[5] {
                  lblOptBox[4].becomeFirstResponder()
                }
                  textField.text? = string
                  return false
              }
       // return false
    }
    
    @objc func textFieldDidChange(textField : UITextField)  {
        let text = textField.text
        if text?.utf16.count == 1 {
            switch textField {
            case lblOptBox[0]:
                lblOptBox[1].becomeFirstResponder()
                
            case lblOptBox[1]:
                lblOptBox[2].becomeFirstResponder()
                
            case lblOptBox[2]:
                lblOptBox[3].becomeFirstResponder()
                
            case lblOptBox[3]:
                lblOptBox[4].resignFirstResponder()
                
            case lblOptBox[4]:
                lblOptBox[5].resignFirstResponder()
                
            case lblOptBox[5]:
                lblOptBox[5].resignFirstResponder()
                
            default:
                break
            }
        } else {
            switch textField {
            
            case lblOptBox[5]:
                lblOptBox[4].becomeFirstResponder()
            
            case lblOptBox[4]:
                lblOptBox[3].becomeFirstResponder()
            
            case lblOptBox[3]:
                lblOptBox[2].becomeFirstResponder()
                
            case lblOptBox[2]:
                lblOptBox[1].becomeFirstResponder()
                
            case lblOptBox[1]:
                lblOptBox[0].becomeFirstResponder()
                
            case lblOptBox[0]:
                lblOptBox[0].resignFirstResponder()
                
            default:
                break
            }
        }
    }
    
    func userInputCombineString()->String{
        var string = ""
        for field in lblOptBox{
            string.append(field.text!)
            
        }
        return string
    }
    @objc func callApi() {
        otp = userInputCombineString()
        if otp == "" ||  otp.count < 6 {
            showAlertMessage(title: "", msg: "Enter valid OTP")
        } else {
            if isFirebase == true {
                doVerifyFirebaseOTP()
            }else{
                doCallLogin()
            }
        }
    }
    @IBAction func onClickVerify(_ sender: Any) {
        
        otp = userInputCombineString()
        if otp == "" ||  otp.count < 6 {
            showAlertMessage(title: "", msg: "Enter valid OTP")
        } else {
            if isFirebase == true {
                doVerifyFirebaseOTP()
            }else{
                doCallLogin()
            }
        }
    }
    @IBAction func onClickResend(_ sender: UIButton) {
        if isFirebase == true {
            doRequestFirebaseOTP()
        }else{
            doSendOtp(otpType:String(sender.tag))
        }
    }
    func doUnbleRsend() {
        self.count = 30
        viewResendOtp.isHidden = true
//        heightButtonResend.constant = 0
        
    }
    func doUnbleSend() {
        self.count = 30
        viewResendOtp.isHidden = true
//        heightButtonResend.constant = 0
        
    }
    
    @IBAction func onClickClose(_ sender: Any) {
        self.dismiss(animated: true, completion: nil)
    }
    func doVerifyFirebaseOTP() {
           if let verificationID = UserDefaults.standard.string(forKey: StringConstants.KEY_FB_AUTH_VERIFICATION_ID) {
               let credential = PhoneAuthProvider.provider().credential(withVerificationID: verificationID, verificationCode: otp)
               
               Auth.auth().signIn(with: credential) { authResult, error in
                   if let error = error {
                       debugPrint(error)
                       self.showAlertMessage(title: "", msg: "OTP doesn't match")
                       return
                   }
                 
                   if Auth.auth().currentUser != nil {
                       self.doCallLogin()
                   }
               }
           }
       }
    func doRequestFirebaseOTP() {
          Auth.auth().languageCode = "en"
          let phoneNumber = "\(self.countrycode) \(self.mobile ?? "")"
          
          PhoneAuthProvider.provider().verifyPhoneNumber(phoneNumber, uiDelegate: nil) { [self] verificationId, error in
              if error != nil {
                  return
              }
                  
              if verificationId != "" {
                  UserDefaults.standard.set(verificationId, forKey: StringConstants.KEY_FB_AUTH_VERIFICATION_ID)
                  self.doUnbleRsend()
              }
              else {
                  self.showAlertMessage(title: "", msg: "Please try again later.")
              }
          }
      }
      
    func doSendOtp(otpType : String! = "0") {
       
        showProgress()
       
        let params = ["key":apiKey(),
                      "technicianLogin":"technicianLogin",
                      "emp_mobile":mobile!,
                      "society_id":society_id!,
                      "language_id":doGetLanguageId(),
                      "isFirebase":"\(self.isFirebase)"]
//        "otp_type":otpType!,
//        "is_firebase":"\(IsFirebase)",
//        "country_code":self.countrycode
        debugPrint("param" , params)
        
        let requrest = AlamofireSingleTon.sharedInstance
        
        requrest.requestPost(serviceName: ServiceNameConstants.otp_controller, parameters: params) { (json, error) in
            
            if json != nil {
                self.hideProgress()
                debugPrint(json as Any)
                do {
                    let loginResponse = try JSONDecoder().decode(LoginResponse.self, from:json!)
                    debugPrint(loginResponse.countryId ?? "")
                    UserDefaults.standard.setValue(loginResponse.countryId, forKey: "countryid")
                    UserDefaults.standard.synchronize()
                    
                    if loginResponse.status == "200" {
                        self.doUnbleRsend()
                        
                    }else {
                        //                        UserDefaults.standard.set("0", forKey: StringConstants.KEY_LOGIN)
                        self.showAlertMessage(title: "Alert", msg: loginResponse.message)
                    }
                } catch {
                    debugPrint("parse error")
                }
            }
        }
    }
    func doCallLogin() {
        
        showProgress()
     
        let IsFirebase = UserDefaults.standard.bool(forKey: StringConstants.KEY_IS_FIREBASE)
        debugPrint(IsFirebase)
        let uuid = UUID().uuidString
        UserDefaults.standard.set(uuid, forKey: "UniqueId")
        if isFirebase == true {
            otp = ""
        }
      
        let params = ["key":apiKey(),
                      "technicianVerify":"technicianVerify",
                      "society_id":society_id!,
                      "user_mobile":mobile!,
                      "emp_token": UserDefaults.standard.string(forKey: StringConstants.KEY_DEVICE_TOKEN) ?? "",
                      "device_mac":uuid,
                      "otp":otp,
                      "country_code":countrycode,
                      "emp_mobile":mobile!,
                      "is_firebase":"\(self.isFirebase)"]
        
        
        debugPrint("param" , params) 
        
        let requrest = AlamofireSingleTon.sharedInstance
        requrest.requestPost(serviceName: ServiceNameConstants.otp_controller, parameters: params) { (json, error) in
            
            if json != nil {
                self.hideProgress()
                debugPrint(json as Any)
                do {
                    let loginResponse = try JSONDecoder().decode(LoginResponseNew.self, from:json!)
                    
                    
                    if loginResponse.status == "200" {
                        UserDefaults.standard.set(loginResponse.country_id, forKey:"countryid")
                        UserDefaults.standard.synchronize()
                        UserDefaults.standard.set(loginResponse.emp_profile, forKey: StringConstants.KEY_PROFILE_PIC)
                        if let encoded = try? JSONEncoder().encode(loginResponse) {
                            UserDefaults.standard.set(encoded, forKey: StringConstants.KEY_LOGIN_DATA)
                        }
                        UserDefaults.standard.set(self.country_id, forKey: StringConstants.COUNTRYID)
                        UserDefaults.standard.set(self.state_id, forKey: StringConstants.STATEID)
                        UserDefaults.standard.set(self.city_id, forKey: StringConstants.CITYID)
                        UserDefaults.standard.set("1", forKey: StringConstants.KEY_LOGIN)
                        self.dismiss(animated: false, completion: {
                            self.pushClossure!()
                        })
                    }else {
                        self.showAlertMessage(title: "Alert", msg: loginResponse.message ?? "")
                    }
                } catch {
                    debugPrint("parse error")
                }
            }
        }
    }
}
