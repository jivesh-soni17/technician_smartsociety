//
//  BaseVC.swift
//  Finca
//
//  Created by anjali on 24/05/19.
//  Copyright © 2019 anjali. All rights reserved.
//

import UIKit
import Toast_Swift
import Lightbox
//import EzPopup
import Alamofire
import Photos
import AVKit
import AVFoundation
import NVActivityIndicatorView
struct alphabetModel {
    var imageIdentifier : String!
    var alphabetImage : UIImage!
}

enum ToastType{
    case Success
    case Faliure
    case Warning
    case Information
}

enum DialogStyle {
    case Success
    case Delete
    case Info
    case Cancel
    case General
    case Add
    case Notice
    case DeleteTimeline
}

class BaseVC: UIViewController , UITextFieldDelegate{
    
    var PView : NVActivityIndicatorView!
    var viewSub : UIView!
    var overlyView = UIView()
    var successStyle = ToastStyle()
    var failureStyle = ToastStyle()
    var warningStyle = ToastStyle()
    var infoStyle = ToastStyle()
    var alphabetImageArray = [alphabetModel]()
    private  let instance =  LocalStorage.instance
  //  let request = AlamofireSingleTon.sharedInstance
    public let stateId = UserDefaults.standard.string(forKey: StringConstants.STATEID)
    public let countryId = UserDefaults.standard.string(forKey: StringConstants.COUNTRYID)
    public let cityId = UserDefaults.standard.string(forKey: StringConstants.CITYID)
    
    public let mainStoryboard = UIStoryboard(name: "Main", bundle: nil)
    public let refreshControl = UIRefreshControl()
    
    override func viewDidLoad() {
        super.viewDidLoad()
      
        initToastStyles()
        refreshControl.tintColor = ColorConstant.primaryColor
       
       
       
        alphabetImageArray.append(alphabetModel(imageIdentifier: "a", alphabetImage: UIImage(named: "a")))
        alphabetImageArray.append(alphabetModel(imageIdentifier: "b", alphabetImage: UIImage(named: "b")))
        alphabetImageArray.append(alphabetModel(imageIdentifier: "c", alphabetImage: UIImage(named: "c")))
        alphabetImageArray.append(alphabetModel(imageIdentifier: "d", alphabetImage: UIImage(named: "d")))
        alphabetImageArray.append(alphabetModel(imageIdentifier: "e", alphabetImage: UIImage(named: "e")))
        alphabetImageArray.append(alphabetModel(imageIdentifier: "f", alphabetImage: UIImage(named: "f")))
        alphabetImageArray.append(alphabetModel(imageIdentifier: "g", alphabetImage: UIImage(named: "g")))
        alphabetImageArray.append(alphabetModel(imageIdentifier: "h", alphabetImage: UIImage(named: "h")))
        alphabetImageArray.append(alphabetModel(imageIdentifier: "i", alphabetImage: UIImage(named: "i")))
        alphabetImageArray.append(alphabetModel(imageIdentifier: "j", alphabetImage: UIImage(named: "j")))
        alphabetImageArray.append(alphabetModel(imageIdentifier: "k", alphabetImage: UIImage(named: "k")))
        alphabetImageArray.append(alphabetModel(imageIdentifier: "l", alphabetImage: UIImage(named: "l")))
        alphabetImageArray.append(alphabetModel(imageIdentifier: "m", alphabetImage: UIImage(named: "m")))
        alphabetImageArray.append(alphabetModel(imageIdentifier: "n", alphabetImage: UIImage(named: "n")))
        alphabetImageArray.append(alphabetModel(imageIdentifier: "o", alphabetImage: UIImage(named: "o")))
        alphabetImageArray.append(alphabetModel(imageIdentifier: "p", alphabetImage: UIImage(named: "p")))
        alphabetImageArray.append(alphabetModel(imageIdentifier: "q", alphabetImage: UIImage(named: "q")))
        alphabetImageArray.append(alphabetModel(imageIdentifier: "r", alphabetImage: UIImage(named: "r")))
        alphabetImageArray.append(alphabetModel(imageIdentifier: "s", alphabetImage: UIImage(named: "s")))
        alphabetImageArray.append(alphabetModel(imageIdentifier: "t", alphabetImage: UIImage(named: "t")))
        alphabetImageArray.append(alphabetModel(imageIdentifier: "u", alphabetImage: UIImage(named: "u")))
        alphabetImageArray.append(alphabetModel(imageIdentifier: "v", alphabetImage: UIImage(named: "v")))
        alphabetImageArray.append(alphabetModel(imageIdentifier: "w", alphabetImage: UIImage(named: "w")))
        alphabetImageArray.append(alphabetModel(imageIdentifier: "x", alphabetImage: UIImage(named: "x")))
        alphabetImageArray.append(alphabetModel(imageIdentifier: "y", alphabetImage: UIImage(named: "y")))
        alphabetImageArray.append(alphabetModel(imageIdentifier: "z", alphabetImage: UIImage(named: "z")))
        

    }
    override func viewDidAppear(_ animated: Bool) {
        
    }
    override func viewDidDisappear(_ animated: Bool) {
       
    }
   
    func initToastStyles(){
        successStyle.messageColor = #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
        successStyle.backgroundColor = #colorLiteral(red: 0.4666666687, green: 0.7647058964, blue: 0.2666666806, alpha: 1)

        failureStyle.messageColor = #colorLiteral(red: 1.0, green: 1.0, blue: 1.0, alpha: 1.0)
        failureStyle.backgroundColor = #colorLiteral(red: 0.7450980544, green: 0.1568627506, blue: 0.07450980693, alpha: 1)

        warningStyle.messageColor = #colorLiteral(red: 0, green: 0, blue: 0, alpha: 1)
        warningStyle.backgroundColor = #colorLiteral(red: 0.9137254902, green: 0.6784313725, blue: 0.1921568627, alpha: 1)

        infoStyle.messageColor = #colorLiteral(red: 1.0, green: 1.0, blue: 1.0, alpha: 1.0)
        //infoStyle.backgroundColor = UIColor(named: "blue_500")!
    }
    func doReturnImage(from alphabet:String!)->UIImage!{
        var image : UIImage!
        for item in alphabetImageArray{
            if item.imageIdentifier.lowercased() == alphabet.lowercased(){
                image = item.alphabetImage
            }
        }
        return image
    }
   
    func addKeyboardAccessory(textViews: [UITextView], dismissable: Bool = true, previousNextable: Bool = true) {
        for (index, textField) in textViews.enumerated() {
            let toolbar: UIToolbar = UIToolbar()
            toolbar.sizeToFit()

            var items = [UIBarButtonItem]()
            if previousNextable {
                let previousButton = UIBarButtonItem(image: UIImage(named: "up-arrow"), style: .plain, target: nil, action: nil)
                previousButton.width = 30
                if textField == textViews.first {
                    previousButton.isEnabled = false
                } else {
                    previousButton.target = textViews[index - 1]
                    previousButton.action = #selector(UITextField.becomeFirstResponder)
                }

                let nextButton = UIBarButtonItem(image: UIImage(named: "down-arrow"), style: .plain, target: nil, action: nil)
                nextButton.width = 30
                if textField == textViews.last {
                    nextButton.isEnabled = false
                } else {
                    nextButton.target = textViews[index + 1]
                    nextButton.action = #selector(UITextField.becomeFirstResponder)
                }
                items.append(contentsOf: [previousButton, nextButton])
            }
            let spacer = UIBarButtonItem(barButtonSystemItem: .flexibleSpace, target: nil, action: nil)
            let doneButton = UIBarButtonItem(barButtonSystemItem: .done, target: view, action: #selector(UIView.endEditing))
            items.append(contentsOf: [spacer, doneButton])
            toolbar.setItems(items, animated: false)
            textField.inputAccessoryView = toolbar
        }
    }
    func addKeyboardAccessory(textFields: [UITextField], dismissable: Bool = true, previousNextable: Bool = true) {
        for (index, textField) in textFields.enumerated() {
            let toolbar: UIToolbar = UIToolbar()
            toolbar.sizeToFit()
            
            var items = [UIBarButtonItem]()
            if previousNextable {
                let previousButton = UIBarButtonItem(image: UIImage(named: "KeyboardArrowUp"), style: .plain, target: nil, action: nil)
                previousButton.width = 10
                if textField == textFields.first {
                    previousButton.isEnabled = false
                } else {
                    previousButton.target = textFields[index - 1]
                    previousButton.action = #selector(UITextField.becomeFirstResponder)
                }
                
                let nextButton = UIBarButtonItem(image: UIImage(named: "KeyboardArrowDown"), style: .plain, target: nil, action: nil)
                nextButton.width = 10
                if textField == textFields.last {
                    nextButton.isEnabled = false
                } else {
                    nextButton.target = textFields[index + 1]
                    nextButton.action = #selector(UITextField.becomeFirstResponder)
                }
                items.append(contentsOf: [previousButton, nextButton])
            }
            let spacer = UIBarButtonItem(barButtonSystemItem: .flexibleSpace, target: nil, action: nil)
            let doneButton = UIBarButtonItem(barButtonSystemItem: .done, target: view, action: #selector(UIView.endEditing))
            items.append(contentsOf: [spacer, doneButton])
            toolbar.setItems(items, animated: false)
            textField.inputAccessoryView = toolbar
        }
    }
   
 
    func doCall(on PhoneNumber : String!){
        
        
     //   let phone = lblAltPhoneNum.text!
             
              let splitedPhoneNoArr = PhoneNumber.components(separatedBy: " ")
              let countryCode = splitedPhoneNoArr[0]
              let onlyNo: String? = splitedPhoneNoArr.count > 1 ? splitedPhoneNoArr[1] : nil
              let phoneNo: String? = countryCode + onlyNo!
              debugPrint(onlyNo!)
              debugPrint(countryCode)
              if let number = phoneNo {
                  if let phoneCallURL = URL(string: "telprompt://\(number)") {
                      let application:UIApplication = UIApplication.shared
                      if (application.canOpenURL(phoneCallURL)) {
                          
                          if #available(iOS 10.0, *) {
                              application.open(phoneCallURL, options: [:], completionHandler: nil)
                          } else {
                              // Fallback on earlier versio
                              application.openURL(phoneCallURL as URL)
                          }
                      }else{
                          debugPrint("dialer N/A")
                      }
                  }
              }
      
    }
    
    
    func addRefreshControlTo(collectionView : UICollectionView){
        if #available(iOS 10.0, *) {
            collectionView.refreshControl = refreshControl
        } else {
            collectionView.addSubview(refreshControl)
        }
        refreshControl.addTarget(self, action: #selector(pullToRefreshData(_:)), for: .valueChanged)
    }
    func addRefreshControlTo(tableView:UITableView){
        if #available(iOS 10.0, *) {
            tableView.refreshControl = refreshControl
        } else {
            tableView.addSubview(refreshControl)
        }
        refreshControl.addTarget(self, action: #selector(pullToRefreshData(_:)), for: .valueChanged)
        
    }
    @objc func pullToRefreshData(_ sender:Any){
        
        fetchNewDataOnRefresh()
        
    }
    func hidePull() {
        refreshControl.endRefreshing()
    }
    func fetchNewDataOnRefresh(){
        
    }
    
   
    
    func hideKeyBoardHideOutSideTouch() {
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(self.dismissKeyboard (_:)))
        self.view.addGestureRecognizer(tapGesture)
    }
    
    @objc func dismissKeyboard (_ sender: UITapGestureRecognizer) {
        view.endEditing(true)
    }
    func doneButtonOnKeyboard(textField: [UITextField]){
        for item in textField{
            let kb = UIToolbar()
            kb.sizeToFit()
            let flexSpace = UIBarButtonItem(barButtonSystemItem: .flexibleSpace, target: nil, action: nil)
            let doneButton = UIBarButtonItem(title: "Done", style: .done, target: self, action: #selector(doneClickKeyboard))
            kb.items = [flexSpace,doneButton]
            item.inputAccessoryView = kb
        }
    }
    func doneButtonOnKeyboard(textField: UITextField){
        let kb = UIToolbar()
        kb.sizeToFit()
        let flexSpace = UIBarButtonItem(barButtonSystemItem: .flexibleSpace, target: nil, action: nil)
        let doneButton = UIBarButtonItem(title: "Done", style: .done, target: self, action: #selector(doneClickKeyboard))
        kb.items = [flexSpace,doneButton]
        textField.inputAccessoryView = kb
    }
    func doneButtonOnKeyboard(textField: UITextView){
        let kb = UIToolbar()
        kb.sizeToFit()
        let flexSpace = UIBarButtonItem(barButtonSystemItem: .flexibleSpace, target: nil, action: nil)
        let doneButton = UIBarButtonItem(title: "Done", style: .done, target: self, action: #selector(doneClickKeyboard))
        kb.items = [flexSpace,doneButton]
        textField.inputAccessoryView = kb
    }
    @objc func doneClickKeyboard(){
        view.endEditing(true)
    }
    //end
    func isKeyPresentInUserDefaults(key: String) -> Bool {
        return UserDefaults.standard.object(forKey: key) != nil
    }

    func closeKeyboard() {
        view.endEditing(true)
    }
    //star
    
    //Todo show alert for messsage only
    func showAlertMessage(title:String, msg:String) {
        var temp = title
        if temp.lowercased().contains("alert"){
            temp = ""
        }
        let alert = UIAlertController(title: temp, message: msg, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title:  "Ok", style: .default, handler: { action in
            // self.onClickDone()
        }))
        self.present(alert, animated: true)
    }
    //Todo show alert for messsage only with click
    func showAlertMessageWithClick(title:String, msg:String) {
        let alert = UIAlertController(title: title, message: msg, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: doGetValueLanguage(forKey: "ok"), style: .default, handler: { action in
            
            alert.dismiss(animated: true, completion: nil)
            self.onClickDone()
        }))
        
        self.present(alert, animated: true)
    }
    func onClickDone() {
        
    }
    //end
    
    func showProgress() {
      //  debugPrint("showProgress")
        viewSub = UIView(frame: CGRect(x: 0, y: 0, width: view.frame.width, height: view.frame.height))
        viewSub.backgroundColor = UIColor.black.withAlphaComponent(0.8)
        //    myView.frame.height/2
        viewSub.backgroundColor = UIColor.black.withAlphaComponent(0.2)
        //    myView.frame.height/2
        let frame = CGRect(x: 0, y: 0, width: 80, height: 80)
        
        PView = NVActivityIndicatorView(frame: frame, type: .circleStrokeSpin, color: ColorConstant.primaryColor,  padding: 15)
        PView.center = viewSub.center
        PView.backgroundColor = UIColor.white
        PView.layer.cornerRadius = 10
        PView.layer.shadowOpacity = 0.5
        PView.layer.masksToBounds = false
        PView.layer.shadowOffset = CGSize.zero
        viewSub.addSubview(PView)
        PView.startAnimating()
        self.view.addSubview(viewSub)
    }
    func returnImageFromUrl(StringUrl Url : String) -> UIImage!{
        let url = Url.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed)!
        var image : UIImage!
        AF.request(url).responseData(completionHandler: { response in
            if let img = UIImage(data: response.data!){
                image = img
            }
        })
        return image
    }
    func OpenImageDisplay(imgArray:[String]!,context:UIViewController){
        var images = [LightboxImage]()
        for image in imgArray{
            images.append(LightboxImage(imageURL:URL(string:image)!))
        }
        let controller = LightboxController(images: images)
        controller.pageDelegate = self
        controller.dismissalDelegate = self
        controller.dynamicBackground = true
        controller.modalPresentationStyle = .fullScreen
        // Present your controller.
        parent?.present(controller, animated: true, completion: nil)
    }
    
    func hideProgress() {
        PView.stopAnimating()
        viewSub.removeFromSuperview()
    }
    
    override var preferredStatusBarStyle: UIStatusBarStyle {
        return .lightContent // .default
    }
    func getHeaders() -> HTTPHeaders {
  
        return ["key":BaseVC().apiKey()] //"key": "prestigeapikey"]//
        }
    func GetthreeDigitMobilenumber() -> String {
        
        let str = ""
        let last3 = String(str.suffix(3))
        return last3
    }
    func currentpassword() -> String {
        let pass = ""
//        if  self.isKeyPresentInUserDefaults(key: StringConstants.KEY_LOGIN)
//        {
//            let subMobile = GetthreeDigitMobilenumber()
//            let societyId = doGetLocalDataUser().societyID ?? ""
//            let userid = doGetLocalDataUser().userID ?? ""
//            pass  = "\(userid)@\(subMobile)@\(societyId)"
//        }
        return pass
    }
    func doCheckIsLocalDataIsThere() -> Bool {
        return  isKeyPresentInUserDefaults(key: StringConstants.KEY_LOGIN_DATA)
    }
    func doPopBAck(){
        
        self.navigationController?.popViewController(animated: true)
        
    }
    func changeButtonImageColor(btn:UIButton , image:String,color:UIColor) {
        
        let origImage = UIImage(named: image)
        let tintedImage = origImage?.withRenderingMode(UIImage.RenderingMode.alwaysTemplate)
        btn.setImage(tintedImage, for: .normal)
        btn.tintColor = color
    }
    func convertImageTobase64(imageView:UIImageView) -> String {
       
        let imageData = imageView.image?.jpegData(compressionQuality: 0.25)
        if  imageData == nil{
            return ""
        }
        //let imageData = UIImageJPEGRepresentation(imageView.image!,0.25)
        let strBase64 = imageData!.base64EncodedString(options: .lineLength64Characters)
        
        return strBase64
    }
    func isValidEmail(email:String) -> Bool {
        let emailRegEx = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
        
        let emailTest = NSPredicate(format:"SELF MATCHES %@", emailRegEx)
        return emailTest.evaluate(with: email)
    }
    func getChatCount() -> String{
        if isKeyPresentInUserDefaults(key: StringConstants.CHAT_STATUS) {
            return UserDefaults.standard.string(forKey: StringConstants.CHAT_STATUS)!
        } else {
            return  "0"
        }
        
    }
    func getNotiCount() -> String{
        if isKeyPresentInUserDefaults(key: StringConstants.READ_STATUS) {
            return UserDefaults.standard.string(forKey: StringConstants.READ_STATUS)!
        } else {
            return  "0"
        }
        
    }
    func toast(message:String!,type:ToastType,duration : Double! = 2){
        switch (type) {
        case .Success: //success toast
            self.view.makeToast(message,duration:duration,position:.bottom,style:self.successStyle)
            break;
        case .Faliure: //faliure toast
            self.view.makeToast(message,duration:duration,position:.bottom,style:self.failureStyle)
            break;
        case .Warning: //warning toast
            self.view.makeToast(message,duration:duration,position:.bottom,style:self.warningStyle)
            break;
        case .Information: //info toast
            self.view.makeToast(message,duration:duration,position:.bottom,style:self.infoStyle)
            break;
        }
    }

    func convertToDictionary(text: String) -> [AnyHashable: Any]? {
        if let data = text.data(using: .utf8) {
            do {
                return try JSONSerialization.jsonObject(with: data, options: []) as? [AnyHashable: Any]
            } catch {
                debugPrint(error.localizedDescription)
            }
        }
        return nil
    }

    func removeToast() {
        self.view.hideAllToasts(includeActivity: true, clearQueue: true)
    }
    func baseUrl() -> String {
        var url = ""
        
        if isKeyPresentInUserDefaults(key:  StringConstants.KEY_BASE_URL) {
            url = UserDefaults.standard.string(forKey: StringConstants.KEY_BASE_URL)! + StringConstants.APINEW
        }
        return url
    }
    func apiKey() -> String {
        var url = ""
        
        if isKeyPresentInUserDefaults(key:  StringConstants.KEY_API_KEY) {
            url = UserDefaults.standard.string(forKey: StringConstants.KEY_API_KEY)!
         }
        return url
    }

    func pushVC(vc : UIViewController) {
        self.navigationController?.pushViewController(vc, animated: true)
    }
    func doneButtonOnKeyboardWithIcon(textField: UITextField){
        let kb = UIToolbar()
        kb.sizeToFit()
        let flexSpace = UIBarButtonItem(barButtonSystemItem: .flexibleSpace, target: nil, action: nil)
        let doneButton = UIBarButtonItem(title: "", style: .done, target: self, action: #selector(doneClickKeyboard))
        let origImage = UIImage(named: "keypad")
        let tintedImage = origImage?.withRenderingMode(.alwaysTemplate)
        doneButton.image = tintedImage
        doneButton.tintColor = ColorConstant.colorP
        kb.items = [flexSpace,doneButton]
        textField.inputAccessoryView = kb

    }
    func doSetNotificationCounterOnAppIcon(count:String) {
           let badgeCount: Int = Int(count) ?? 0
           let application = UIApplication.shared
           let center = UNUserNotificationCenter.current()
           center.requestAuthorization(options:[.badge, .alert, .sound]) { (granted, error) in
               if granted {
                   DispatchQueue.main.async {
                       application.registerForRemoteNotifications()
                   }
               }
           }
           if #available(iOS 16.0, *) {
               center.setBadgeCount(badgeCount) { error in
                   if let error = error {
                       debugPrint("Failed to set badge count: \(error.localizedDescription)")
                   }
               }
           } else {
               application.applicationIconBadgeNumber = badgeCount
           }
       }
    func setPlaceholderLocal(key : String! = "", value : String!){
        UserDefaults.standard.set(value, forKey: StringConstants.KEY_DYANAMIC_PLACEHOLDE)
        
    }
    func getPlaceholderLocal(key : String! = "") -> String{
        return UserDefaults.standard.string(forKey: StringConstants.KEY_DYANAMIC_PLACEHOLDE) ?? ""
    }
    func localCurrency() -> String {
        let curruncy = ""
//        if doGetLocalDataUser().currency != nil {
//            curruncy =  doGetLocalDataUser().currency
//        }
        return curruncy
    }
    func getAssetThumbnailNew(asset: PHAsset) -> UIImage {
        let manager = PHImageManager.default()
        let option = PHImageRequestOptions()
        var thumbnail = UIImage()
        option.isSynchronous = true
        manager.requestImage(for: asset, targetSize: CGSize(width: asset.pixelWidth, height: asset.pixelWidth), contentMode: .aspectFit, options: option, resultHandler: {(result, info)->Void in
            thumbnail = result!
        })
        return thumbnail
    }
    func setThreeCorner(viewMain : UIView) {
        viewMain.layer.maskedCorners = [.layerMaxXMinYCorner,.layerMinXMaxYCorner,.layerMinXMinYCorner]
    }
    func doGetLanguageId() -> String {
        if let id = UserDefaults.standard.string(forKey: StringConstants.LANGUAGE_ID) {
            return id
        }
        return "1"
    }
   
    func hideChat() -> Bool {
        return UserDefaults.standard.bool(forKey: StringConstants.KEY_HIDE_CHAT)
    }
    func hideTimeline() -> Bool {
        return UserDefaults.standard.bool(forKey: StringConstants.KEY_HIDE_TIMELINE)
    }
    func hideProfessional() -> Bool {
        return UserDefaults.standard.bool(forKey: StringConstants.KEY_HIDE_PROFESSIONAL)
    }
    func addPopView(vc : UIViewController) {
        vc.view.backgroundColor = UIColor.black.withAlphaComponent(0.6)
        self.addChild(vc)  // add child for main view
        self.view.addSubview(vc.view)
    }
    func playVideo(url: URL) {
   let player = AVPlayer(url: url)

        let vc = AVPlayerViewController()
        vc.player = player
        
        self.present(vc, animated: true) { vc.player?.play() }
    }
//    func setupMarqee(label : MarqueeLabel) {
//        label.type = .continuous
//        label.animationCurve = .easeIn
//        label.fadeLength = 10.0
//        label.leadingBuffer = 0
//        label.trailingBuffer = 0
//    }
    func removeSpaceFromUrl(stringUrl:String)->URL
    {
        let urlString = stringUrl.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed)
        let url = URL(string: urlString ?? "")
        return url!
    }
    
    
    //TODO this function use get language value against key
    func doGetValueLanguage(forKey : String) -> String {
        if  let data  = UserDefaults.standard.value(forKey: StringConstants.LANGUAGE_DATA)  {
            let dictLo :NSDictionary = data  as! NSDictionary
            if  let value = dictLo.value(forKey: forKey)as? String {
                return value
            }
        }
        
        return  ""
    }
    func doGetValueLanguageArrayString(forKey : String) -> [String] {
        if  let data  = UserDefaults.standard.value(forKey: StringConstants.LANGUAGE_DATA)  {
            let dictLo :NSDictionary = data  as! NSDictionary
            let value = dictLo.value(forKey: forKey)as! [String]
            return value
        }
        return  [String]()
    }
     //End
    func  instanceLocal() -> LocalStorage {
        return instance
    }
    
    func showAttachmentDialog(msg : String , isShowFile : Bool = false){
        let alert = UIAlertController(title: msg, message: nil, preferredStyle: .actionSheet)
        alert.addAction(UIAlertAction(title: "camera", style: .default, handler: { _ in
            self.tapOpenMedia(type: .camera)
        }))
        
        alert.addAction(UIAlertAction(title: "gallery", style: .default, handler: { _ in
            self.tapOpenMedia(type: .gallery)
        }))
        if isShowFile {
            alert.addAction(UIAlertAction(title: "choose from document", style: .default, handler: { (UIAlertAction) in
                self.tapOpenMedia(type: .fileExplore)
            }))
        }
        
        alert.addAction(UIAlertAction.init(title: "cancel", style: .cancel, handler: nil))
        
        self.present(alert, animated: true, completion: nil)
         
    }
    func tapOpenMedia(type : MediaType){
   
    }
    func doGetLocalDataUser()->LoginResponseNew{
        var userLocalData : LoginResponseNew? = nil
        if let data = UserDefaults.standard.data(forKey: StringConstants.KEY_LOGIN_DATA), let decoded = try? JSONDecoder().decode(LoginResponseNew.self, from: data){
            userLocalData = decoded
        }
        return userLocalData!
    }
    
    
}

extension BaseVC:LightboxControllerPageDelegate,LightboxControllerDismissalDelegate{
    
    
    func lightboxControllerWillDismiss(_ controller: LightboxController) {
       
    }
    
    func lightboxController(_ controller: LightboxController, didMoveToPage page: Int) {
        debugPrint(page)
    }
}
extension String {

    func isEmptyOrWhitespace() -> Bool {
        // Check empty string
        if self.isEmpty {
            return true
        }
        // Trim and check empty string
        return (self.trimmingCharacters(in: .whitespaces) == "")
    }
}
extension UIStoryboard {
    func visitors() -> UIStoryboard {
        return UIStoryboard(name: "Visitors", bundle: nil)
    }
    
    func resource() -> UIStoryboard {
        return UIStoryboard(name: "Resource", bundle: nil)
    }
    func mainStory() -> UIStoryboard {
        return UIStoryboard(name: "Main", bundle: nil)
    }
    func login() -> UIStoryboard {
        return UIStoryboard(name: "Login", bundle: nil)
    }
  
}
enum MediaType{
    case camera
    case gallery
    case fileExplore
}
