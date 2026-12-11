//
//  HomeVC.swift
//  TechnicianFincasys
//
//  Created by Amit Gohel on 27/10/21.
//

import UIKit
import Kingfisher
import CoreMedia
import MobileCoreServices
//import EzPopup

class HomeVC: BaseVC,FlagDelegate, UIImagePickerControllerDelegate & UINavigationControllerDelegate {
    var maintenancedate = ""
    var assetsid = ""
    var assetsmaintenanceid = ""
    var assetscategoryid = ""
    func PassFlag(maintenance_date: String!, assets_id: String!, assets_maintenance_id: String!, assets_category_id: String!) {
        maintenancedate = maintenance_date
        assetsid = assets_id
        assetsmaintenanceid = assets_maintenance_id
        assetscategoryid = assets_category_id
        vwBubble.isHidden = false
    }
    
    @IBOutlet weak var txtonholdrsn: UITextView!
    @IBOutlet weak var viewOnholdmain: UIView!
    @IBOutlet weak var lblonholdcount: UILabel!
    @IBOutlet weak var CvMainHeight: NSLayoutConstraint!
    @IBOutlet weak var cvMaintenance: UICollectionView!
    @IBOutlet weak var CvComplain: UICollectionView!
    @IBOutlet weak var imgProfile: UIImageView!
    @IBOutlet weak var lblUserName: UILabel!
    @IBOutlet weak var lblOpenComplain: UILabel!
    @IBOutlet weak var lblCloseComplain: UILabel!
    @IBOutlet weak var lblReopenComplain: UILabel!
    @IBOutlet weak var lblWipComplain: UILabel!
    @IBOutlet weak var notificationView: UIView!
    @IBOutlet weak var lblNoData: UILabel!
    @IBOutlet weak var lblNotificationCount: UILabel!
    @IBOutlet weak var lblNoMaintenance: UILabel!
    @IBOutlet weak var lblNoOfMonths: UILabel!
    @IBOutlet weak var lblthisMonth: UILabel!
    
    @IBOutlet weak var vwBubble: UIView!
    @IBOutlet weak var lblAttachment: UILabel!
    @IBOutlet weak var tfRemark: UITextField!
    @IBOutlet weak var tfAmount: UITextField!
    @IBOutlet weak var imgUpload: UIImageView!
    var ComplainList = [ComplainModel]()
    var filterComplainList = [ComplainModel]()
    var filterListNew : ComplainResponse!
    var categoryArr = [ComplainCategroyModel]()
    var MaintenanceArray = [MaintenanceModel]()
    var scheduleArray = [scheduleModel]()
    let itemCell = "ComplainHomeCell"
    let itemCell1 = "MaintenanceHomeCell"
    var appVersion = ""
    var phoneModel = ""
    var openStatus = ""
    var closeStatus = ""
    var reOpenStatus = ""
    var OnholdStatus = ""
    var wipStatus = ""
    var imgProfileUrl = ""
    var context1 : HomeVC!
    var agreementImage = [UIImage]()
    var count = 0
    var height = 0.0
    var context : NotificationVC!
    var fileUrl:URL!
    var fileAgreement = [URL]()
    var isSelectDoc = false
    var selectType = ""
    var isSelectImage = false
    var notificationArr = [NotificationModule]()
    var isonholdcomplainID = ""
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        txtonholdrsn.delegate = self    // Give TextViewMessage delegate Method
           
        txtonholdrsn.text = "Enter here*"
        txtonholdrsn.textColor = UIColor.lightGray
        viewOnholdmain.isHidden = true
        vwBubble.isHidden = true
        let nib = UINib(nibName: itemCell, bundle: nil)
        CvComplain.register(nib, forCellWithReuseIdentifier: itemCell)
        CvComplain.delegate = self
        CvComplain.dataSource = self
        let nib1 = UINib(nibName: itemCell1, bundle: nil)
        cvMaintenance.register(nib1, forCellWithReuseIdentifier: itemCell1)
        cvMaintenance.delegate = self
        cvMaintenance.dataSource = self
        lblNoMaintenance.isHidden = false
        notificationView.isHidden = true
        lblNoData.isHidden = true
        
        self.addKeyboardAccessory(textViews: [self.txtonholdrsn])

        NotificationCenter.default.addObserver(
            self,
            selector: #selector(handleIncomingNotification(_:)),
            name: NSNotification.Name(rawValue: StringConstants.KEY_NOTIFIATION),
            object: nil
        )
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(handleIncomingNotification(_:)),
            name: UIApplication.willEnterForegroundNotification,
            object: nil
        )
    }

    deinit {
        NotificationCenter.default.removeObserver(self)
    }

    @objc func handleIncomingNotification(_ notification: Notification) {
        DispatchQueue.main.async { [weak self] in
            self?.doGetNotification()
            self?.doCallGetComplainApi()
        }
    }
    func bottomRadius(view: UIView){
        view.clipsToBounds = true
        view.layer.cornerRadius = 10
        view.layer.maskedCorners = [.layerMaxXMaxYCorner, .layerMinXMaxYCorner]
    }
    override func fetchNewDataOnRefresh() {
        self.refreshControl.beginRefreshing()
        self.filterComplainList.removeAll()
        self.CvComplain.reloadData()
        self.cvMaintenance.reloadData()
        self.doCallGetComplainApi()
        self.refreshControl.endRefreshing()

    }
   
    override func viewWillAppear(_ animated: Bool) {
        doCallGetComplainApi()
        doGetNotification()
       
    }
    
    @IBAction func btnOnHoldAction(_ sender: Any) {
        let vc = self.storyboard?.instantiateViewController(withIdentifier: "idJobListVC") as! JobListVC
        vc.complainStatus = self.OnholdStatus
        pushVC(vc: vc)
    }
    @IBAction func btnWIPAction(_ sender: Any) {
        let vc = self.storyboard?.instantiateViewController(withIdentifier: "idJobListVC") as! JobListVC
        vc.complainStatus = self.wipStatus
        pushVC(vc: vc)
    }
    @IBAction func btnReopenAction(_ sender: Any) {
        let vc = self.storyboard?.instantiateViewController(withIdentifier: "idJobListVC") as! JobListVC
        vc.complainStatus = self.reOpenStatus
        pushVC(vc: vc)
    }
    @IBAction func btnOpenAction(_ sender: Any) {
        
        let vc = self.storyboard?.instantiateViewController(withIdentifier: "idJobListVC") as! JobListVC
        vc.complainStatus = self.openStatus
        pushVC(vc: vc)
    }
    
    @IBAction func btnCloseAction(_ sender: Any) {
        let vc = self.storyboard?.instantiateViewController(withIdentifier: "idJobListVC") as! JobListVC
        vc.complainStatus = self.closeStatus
        pushVC(vc: vc)
    }
    override func addRefreshControlTo(tableView:UITableView){
        if #available(iOS 10.0, *) {
            tableView.refreshControl = refreshControl
        } else {
            tableView.addSubview(refreshControl)
        }
        refreshControl.addTarget(self, action: #selector(pullToRefreshData(_:)), for: .valueChanged)
        
    }
    @objc override func pullToRefreshData(_ sender:Any){

        refreshControl.beginRefreshing()
        doCallGetComplainApi()

    }
    
    func doCallAssetsMaintenanceCompletedApi(){
     
             let params = ["key":ServiceNameConstants.API_KEY,
                           "assetsMaintenanceCompleted":"assetsMaintenanceCompleted",
                           "society_id":BaseVC().doGetLocalDataUser().society_id!,
                           "emp_id":BaseVC().doGetLocalDataUser().emp_id!,
                           "assets_id":assetsid,
                           "assets_category_id":assetscategoryid,
                           "assets_maintenance_id":assetsmaintenanceid,
                           "maintenance_date":maintenancedate,
                           "maintenance_amount":tfAmount.text!,
                           "remark":tfRemark.text!,
                           "completed_by":BaseVC().doGetLocalDataUser().emp_name!]
             
             debugPrint("param" , params)
             let request = AlamofireSingleTon.sharedInstance
        request.requestPostMultipartImageAndAudio(serviceName: ServiceNameConstants.assetscontroller, parameters: params, fileURL:fileUrl,compression: 0.5, imageFile: imgUpload.image , fileParam: "maintenance_invoice" ,imageFileParam: "maintenance_photo") { (Data, Err) in
            // request.requestPost(serviceName: ServiceNameConstants.assetscontroller, parameters: params) { (json, error) in
                 BaseVC().refreshControl.endRefreshing()
                // BaseVC().hideProgress()
     
                 if Data != nil {
     
                     do {
     
                         let response = try JSONDecoder().decode(ComplainResponse.self, from:Data!)
                         if response.status == "200" {
                             self.fetchNewDataOnRefresh()
                             self.vwBubble.isHidden = true
                         }else {
                             self.vwBubble.isHidden = true
                             self.fetchNewDataOnRefresh()
                         }
                         
                     } catch {
                         debugPrint("parse error")
                     }
                 }
             }
             request.requestPostMultipartImage(serviceName: ServiceNameConstants.complainController, parameters: params, imageFile: imgUpload.image, fileName: "maintenance_photo", compression: 0.5) { (Data, Err) in
                 if Data != nil {
                     debugPrint(Data as Any)
                     do {
                         let response = try JSONDecoder().decode(CommonResponse.self, from:Data!)
                         if response.status == "200" {
                             self.fetchNewDataOnRefresh()
                             }
                         debugPrint(Data as Any)
                     } catch {
                         debugPrint("parse error")
                     }
                 }
             }
         }
    @IBAction func onClickSubmit(_ sender: Any) {
        doCallAssetsMaintenanceCompletedApi()
    }
    @IBAction func onClickimageChoose(_ sender: Any) {
        selectType = "Profile"
        let alert = UIAlertController(title: "Choose Image", message: nil, preferredStyle: .actionSheet)
        alert.addAction(UIAlertAction(title: "Camera", style: .default, handler: { _ in
            self.openCamera()
        }))
        
        alert.addAction(UIAlertAction(title: "Gallery", style: .default, handler: { _ in
            self.openGallery()
        }))
        
        alert.addAction(UIAlertAction.init(title: "Cancel", style: .cancel, handler: nil))
        
        self.present(alert, animated: true, completion: nil)
    }

    func openCamera()
    {
        if UIImagePickerController.isSourceTypeAvailable(UIImagePickerController.SourceType.camera) {
            let imagePicker = UIImagePickerController()
            imagePicker.delegate = self
            imagePicker.sourceType = UIImagePickerController.SourceType.camera
            imagePicker.allowsEditing = true
            self.present(imagePicker, animated: true, completion: nil)
        }
        else
        {
            let alert  = UIAlertController(title: "Warning", message: "You don't have camera", preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .default, handler: nil))
            self.present(alert, animated: true, completion: nil)
        }
    }
    
    func openGallery()
    {
        if UIImagePickerController.isSourceTypeAvailable(UIImagePickerController.SourceType.photoLibrary){
            let imagePicker = UIImagePickerController()
            imagePicker.delegate = self
            imagePicker.allowsEditing = true
            imagePicker.sourceType = UIImagePickerController.SourceType.photoLibrary
            self.present(imagePicker, animated: true, completion: nil)
        }
        else
        {
            let alert  = UIAlertController(title: "Warning", message: "You don't have permission to access gallery.", preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .default, handler: nil))
            self.present(alert, animated: true, completion: nil)
        }
    }
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]){
        picker.dismiss(animated: true, completion: nil)
        guard let selectedImage = info[.originalImage] as? UIImage else {
            debugPrint("Image not found!")
            return
        }
        if selectType == "Profile" {
            imgUpload.image = selectedImage
            isSelectImage = true
        }
        
            if (picker.sourceType == UIImagePickerController.SourceType.camera) {
                
                let imgName = UUID().uuidString + ".jpeg"
                let documentDirectory = NSTemporaryDirectory()
                let localPath = documentDirectory.appending(imgName)
                
                let data = selectedImage.jpegData(compressionQuality: 0)! as NSData
                data.write(toFile: localPath, atomically: true)
                let imageURL = URL.init(fileURLWithPath: localPath)
               // self.fileUrl = imageURL
               
                
                if  self.selectType == "" {
                    self.fileUrl = imageURL
                    self.fileAgreement.append(imageURL)
                    self.lblAttachment.text = self.fileAgreement[0].absoluteString
                }
                
                
                if  selectType == "Profile" {
                    isSelectImage = true
                    // self.agreementImage.append(selectedImage)
                   
                    if isSelectDoc {
                        isSelectDoc = false
                        self.fileAgreement.removeAll()
                    }
                   // heightOfTenentAgreement.constant = 30
                    
                    self.fileAgreement.append(imageURL)
                    self.agreementImage.append(selectedImage)
                    self.fileUrl = nil
                    DispatchQueue.main.async {
                        //self.cvAgreement.reloadData()
                        
                        if  self.selectType == "" {
                            self.lblAttachment.text = self.fileAgreement[0].absoluteString
                        }
                       
                        debugPrint("::::: ADD DOC HERE")
                    }
                  
                    //   debugPrint("camere agre == " ,  self.agreementImage.count)
                }
            
            }else{
                let imageURL = info[.imageURL] as! URL
                self.fileUrl = imageURL
                
                if  self.selectType == "" {
                    self.lblAttachment.text = self.fileUrl.absoluteString
                }
               
                //   self.tfTenantAgreement.text = "\(imageURL)"
                //   tfTenantAgreement.errorMessage = ""
                if  selectType == "Profile" {
                    isSelectImage = true
                    self.fileAgreement.append(imageURL)
                  
                    DispatchQueue.main.async {
                       // self.fileUrl = imageURL
                        
                        self.fileUrl = nil
                        
                        if let img = info[.editedImage] as? UIImage
                        {
                            //self.ivProfile.image = img
                            debugPrint("imagePickerController edit")
                            
                            self.imgUpload.image = img
                        }
                        else if let img = info[.originalImage] as? UIImage
                        {
                            debugPrint("imagePickerController ordi")
                            self.imgUpload.image = img
                        }
                        
                    }
                } else {
              
                }
                
            }
        
    }
    
    @IBAction func onClickCancel(_ sender: Any) {
        self.vwBubble.isHidden = true
    }
    func btnOpenCamera() {
           //   self.pickerTag = tag
           if UIImagePickerController.isSourceTypeAvailable(UIImagePickerController.SourceType.camera) {
               let imagePicker = UIImagePickerController()
                imagePicker.allowsEditing = true
               imagePicker.delegate = self
               imagePicker.sourceType = UIImagePickerController.SourceType.camera
               imagePicker.allowsEditing = true
               self.present(imagePicker, animated: true, completion: nil)
           }
           else
           {
               let alert  = UIAlertController(title: "Warning", message: "You don't have camera", preferredStyle: .alert)
               alert.addAction(UIAlertAction(title: "ok", style: .default, handler: nil))
               self.present(alert, animated: true, completion: nil)
           }
       }
    func btnOpenGallery() {
        
        if UIImagePickerController.isSourceTypeAvailable(UIImagePickerController.SourceType.photoLibrary){
            
            let imagePicker = UIImagePickerController()
            imagePicker.delegate = self
            imagePicker.allowsEditing = true
            imagePicker.sourceType = UIImagePickerController.SourceType.photoLibrary
            self.present(imagePicker, animated: true, completion: nil)
        }
        else
        {
            let alert  = UIAlertController(title: "Warning", message: "You don't have permission to access gallery.", preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "OK", style: .default, handler: nil))
            self.present(alert, animated: true, completion: nil)
        }
    }
    func showDialogChoser(Alerttitle:String,FileOption:Bool) {
        let alertVC = UIAlertController(title: "", message: "Choose Document", preferredStyle: .actionSheet)
        
        alertVC.addAction(UIAlertAction(title: "Camera", style: .default, handler: { (UIAlertAction) in
            self.btnOpenCamera()
        }))
        alertVC.addAction(UIAlertAction(title: "Gallery", style: .default, handler: { (UIAlertAction) in
            
            self.btnOpenGallery()

        }))
        if FileOption == true {
            
            alertVC.addAction(UIAlertAction(title: "File", style: .default, handler: { (UIAlertAction) in
                self.attachDocument()
            }))
        }
       
        alertVC.addAction(UIAlertAction(title: "Cancel", style: .cancel, handler: { (UIAlertAction) in
            alertVC.dismiss(animated: true, completion: nil)
        }))
        self.present(alertVC, animated: true, completion: nil)
    }
    private func attachDocument() {
        //        let types = [kUTTypePDF, kUTTypeText, kUTTypeRTF, kUTTypeSpreadsheet,kUTTypePNG]
        let importMenu = UIDocumentPickerViewController(documentTypes: [String(kUTTypePDF),String(kUTTypeText),String(kUTTypeRTF),String(kUTTypeSpreadsheet),String(kUTTypePNG),String(kUTTypeJPEG)], in: .import)
        
        if #available(iOS 11.0, *) {
            importMenu.allowsMultipleSelection = false
        }
        
        importMenu.delegate = self
        importMenu.modalPresentationStyle = .formSheet
        
        present(importMenu, animated: true)
    }
    @IBAction func onClickAttachment(_ sender: Any) {
        //selectType = ""
        fileAgreement.removeAll()
        if  fileAgreement.count != 10 {
            
         showDialogChoser(Alerttitle: "select_file", FileOption: true)
         
        } else {
            showAlertMessage(title: "", msg: "Select maximum 10 documents")
        }
    }
    
    @IBAction func btnviewhideAction(_ sender: Any) {
        self.viewOnholdmain.isHidden = true
    }
    @IBAction func btnviewcancelAct(_ sender: Any) {
        self.txtonholdrsn.text = ""
        self.viewOnholdmain.isHidden = true
    }
    
    @IBAction func btnviewOnholdAct(_ sender: Any) {
        if self.txtonholdrsn.text == "Enter here*"
        {
            self.toast(message: "Please Enter Hold Reason" , type: .Information)
        }else{
            doCallSetOnholdComplainApi(complainID :self.isonholdcomplainID )
        }
        
        
    }
    
    func doGetNotification(){
        
        let params = ["key":ServiceNameConstants.API_KEY,
                      "getNotification":"getNotification",
                      "society_id":doGetLocalDataUser().society_id!,
                      "emp_id":doGetLocalDataUser().emp_id!,
                      "read":"",
                      "lng":doGetLanguageId()]
        // getComplain
        debugPrint("param" , params)
        
        let request = AlamofireSingleTon.sharedInstance
        
        request.requestPost(serviceName: ServiceNameConstants.complainController, parameters: params) { (json, error) in
            
            
            if json != nil {
                
                do {
                    
                    let response = try JSONDecoder().decode(NotificationResponse.self, from:json!)
                    if response.status == "200" {
                        self.notificationArr = response.notification
                        if self.notificationArr.count > 0{
                            self.notificationView.isHidden = false
                        }
                        
                        
                    }else {
                        
                    }
                    if response.status == "201"{
                        self.notificationView.isHidden = true
                        return
                    }
                    debugPrint(json as Any)
                } catch {
                    debugPrint("parse error")
                }
            }
        }
    }
    @IBAction func onClickAttendance(_ sender: Any) {
        let vc = self.storyboard?.instantiateViewController(withIdentifier: "idAttendanceVC") as! AttendanceVC
        self.navigationController?.pushViewController(vc, animated: true)
    }
    func doCallGetComplainApi(){
        appVersion = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as! String
        let uuid = UserDefaults.standard.string(forKey: "UniqueId") ?? ""
        phoneModel = UIDevice().name
        self.showProgress()
        let params = ["key":ServiceNameConstants.API_KEY,
                      "getDashboardData":"getDashboardData",
                      "society_id":doGetLocalDataUser().society_id!,
                      "device_mac":uuid,
                      "language_id":doGetLanguageId(),
                      "emp_id":doGetLocalDataUser().emp_id!,
                      "emp_token":UserDefaults.standard.string(forKey: StringConstants.KEY_DEVICE_TOKEN) ?? "",
                      "country_code":doGetLocalDataUser().country_code!,
                      "device":"ios",
                      "version_code":appVersion,
                      "phone_brand":"apple",
                      "phone_model":phoneModel,
                      "user_mobile":doGetLocalDataUser().emp_mobile!]
        // getComplain
        debugPrint("param" , params)
        
        let request = AlamofireSingleTon.sharedInstance
        
        request.requestPost(serviceName: ServiceNameConstants.complainController, parameters: params) { [self] (json, error) in
            self.refreshControl.endRefreshing()
            self.hideProgress()
            
            if json != nil {
                
                do {
                    
                    let response = try JSONDecoder().decode(ComplainResponse.self, from:json!)
                    if response.status == "200" {
                       
                        Utils.setImageFromUrl(imageView: self.imgProfile, urlString: response.emp_profile!)
                        self.imgProfileUrl = response.emp_profile ?? ""
                        self.lblOpenComplain.text = response.open_complain
                        self.lblCloseComplain.text = response.close_complain
                        self.lblReopenComplain.text = response.re_pen_complain
                        self.lblWipComplain.text = response.inprogress_complain
                        self.lblonholdcount.text = response.hold_complain
                        
                     
                        self.lblUserName.text = "Welcome \(response.emp_name ?? "")"
                    
                        self.lblthisMonth.text = response.this_month_name
                        self.categoryArr = response.categroy ?? []
                        self.lblNoOfMonths.text = "0 out of \(response.total_day_in_month ?? "") days"
                        self.MaintenanceArray = response.maintenance ?? []
                        if MaintenanceArray.count != 0 {
                            self.scheduleArray = MaintenanceArray[0].schedule
                            if scheduleArray.count == 0 {
                                lblNoMaintenance.isHidden = false
                            }else {
                                lblNoMaintenance.isHidden = true
                            }
                        }
                        self.count = self.scheduleArray.count
                        if self.count == 0{
                            self.CvMainHeight.constant = 290
                        } else {
                            self.CvMainHeight.constant = CGFloat(290 + self.count * 240)
                        }
                        self.height = self.CvMainHeight.constant
                        self.filterComplainList.removeAll()
                        if let compArray = response.complain{
                            self.ComplainList = compArray
                            self.filterListNew = response
                            self.filterComplainList = self.ComplainList
                            self.doGetNotification()
                           // UserDefaults.standard.set(self.categoryArr[0].category_name, forKey: "CategoryName")
                            
                        }
                        if self.filterListNew != nil{
                            self.openStatus = self.filterListNew.open_status!
                            self.closeStatus = self.filterListNew.close_status!
                            self.reOpenStatus = self.filterListNew.reopen_status!
                            self.wipStatus = self.filterListNew.inprogress_status!
                            self.OnholdStatus = self.filterListNew.hold_status!
                        }
                        
                        if self.filterComplainList.count == 0{
                            //self.lblAssignList.isHidden = true
                            self.lblNoData.isHidden = false
                        }else{
                            //self.lblAssignList.isHidden = false
                           self.lblNoData.isHidden = true
                        }
                        
                        self.CvComplain.reloadData()
        self.cvMaintenance.reloadData()
                      //  self.lblOpenComplain.text = response.open_complain != "" ? response.open_complain : "0"
                       // self.lblCloseComplain.text = response.close_complain != "" ? response.close_complain : "0"
//                        self.lblReopenComplain.text = response.re_pen_complain != "" ? response.re_pen_complain : "0"
//                        self.lblWipComplain.text = response.inprogress_complain != "" ? response.inprogress_complain : "0"
                        self.lblNotificationCount.text = response.unread_notification
//                        self.heightOfSearchView.constant = 56
//
//
//                        self.SearchView.isHidden = false
//                        self.viewNoData.isHidden = true
//                        self.blockStatus  = response.blockStatus ?? ""
//                        self.blockMessage  = response.blockMessage ?? ""
                       
                        
                        //                        for item in response.complain{
                        //                            if item.complainStatus == "1"{
                        //                                if item.ratingStar == "" || item.ratingStar == nil{
                        //                                    self.feedbackPopUp(data : item)
                        //                                    break
                        //                                 }
                        //                            }
                        //                        }
                    }else {
                        if response.status == "201"{
                            self.lblNoData.isHidden = false
                        }
                        self.lblNoData.isHidden = false
//                        self.lblOpenComplain.text = "0"
//                        self.lblCloseComplain.text = "0"
//                        self.lblReopenComplain.text = "0"
//                        self.lblWipComplain.text = "0"
                        self.ComplainList.removeAll()
                        //self.filterComplainList.removeAll()
//                        self.SearchView.isHidden = true
//                        self.viewNoData.isHidden = false
                        self.CvComplain.reloadData()
        self.cvMaintenance.reloadData()
                        Utils.setLoginRootLocation()
                        //self.toast(message: response.message, type: .Faliure)
                    }
                    debugPrint(json as Any)
                } catch {
                    debugPrint("parse error")
                }
            }
        }
    }
    
    
    func doCallSetOnholdComplainApi(complainID : String){
        self.showProgress()
        let params = ["key":ServiceNameConstants.API_KEY,
                      "closeComplainAuto":"closeComplainAuto",
                      "society_id":doGetLocalDataUser().society_id!,
                      "emp_id":doGetLocalDataUser().emp_id!,
                      "complain_id":complainID,
                      "on_hold":"1",
                      "hold_msg":self.txtonholdrsn.text!,
                      "language_id":doGetLanguageId()]
        // getComplain
        debugPrint("param" , params)
        
        let request = AlamofireSingleTon.sharedInstance
        
        request.requestPost(serviceName: ServiceNameConstants.complainController, parameters: params) { (json, error) in
            self.hideProgress()
            
            if json != nil {
                
                do {
                    
                    let response = try JSONDecoder().decode(ComplainResponse.self, from:json!)
                    if response.status == "200" {
                        self.viewOnholdmain.isHidden = true
                        self.doCallGetComplainApi()
                        self.CvComplain.reloadData()
        self.cvMaintenance.reloadData()
                    }else {
                        self.CvComplain.reloadData()
        self.cvMaintenance.reloadData()
                        //                        self.toast(message: response.message, type: .Faliure)
                    }
                    debugPrint(json as Any)
                } catch {
                    debugPrint("parse error")
                }
            }
        }
    }

    func doCallSetInProgressComplainApi(complainID : String){
        self.showProgress()
        let params = ["key":ServiceNameConstants.API_KEY,
                      "inProgressComplain":"inProgressComplain",
                      "society_id":doGetLocalDataUser().society_id!,
                      "emp_id":doGetLocalDataUser().emp_id!,
                      "complain_id":complainID,
                      "language_id":doGetLanguageId()]
        // getComplain
        debugPrint("param" , params)
        
        let request = AlamofireSingleTon.sharedInstance
        
        request.requestPost(serviceName: ServiceNameConstants.complainController, parameters: params) { (json, error) in
            self.hideProgress()
            
            if json != nil {
                
                do {
                    
                    let response = try JSONDecoder().decode(ComplainResponse.self, from:json!)
                    if response.status == "200" {
                        self.doCallGetComplainApi()
                        self.CvComplain.reloadData()
        self.cvMaintenance.reloadData()
                    }else {
                        self.CvComplain.reloadData()
        self.cvMaintenance.reloadData()
                        //                        self.toast(message: response.message, type: .Faliure)
                    }
                    debugPrint(json as Any)
                } catch {
                    debugPrint("parse error")
                }
            }
        }
    }
    func doCallReqForCloseComplainApi(complainID : String){
        self.showProgress()
        let params = ["key":ServiceNameConstants.API_KEY,
                      "closeComplainRequest":"closeComplainRequest",
                      "society_id":doGetLocalDataUser().society_id!,
                      "emp_id":doGetLocalDataUser().emp_id!,
                      "complain_id":complainID,
                      "language_id":doGetLanguageId(),
                      "emp_name":doGetLocalDataUser().emp_name!]
        // getComplain
        debugPrint("param" , params)
        
        let request = AlamofireSingleTon.sharedInstance
        
        request.requestPost(serviceName: ServiceNameConstants.complainController, parameters: params) { (json, error) in
            self.hideProgress()
            
            if json != nil {
                
                do {
                    
                    let response = try JSONDecoder().decode(ComplainResponse.self, from:json!)
                    if response.status == "200" {
                        self.doCallGetComplainApi()
                        self.CvComplain.reloadData()
        self.cvMaintenance.reloadData()
                    }else {
                        self.CvComplain.reloadData()
        self.cvMaintenance.reloadData()
                        //                        self.toast(message: response.message, type: .Faliure)
                    }
                    debugPrint(json as Any)
                } catch {
                    debugPrint("parse error")
                }
            }
        }
    }
    func doCallReqForAutoCloseComplainApi(complainID : String){
        self.showProgress()
        let params = ["key":ServiceNameConstants.API_KEY,
                      "closeComplainAuto":"closeComplainAuto",
                      "society_id":doGetLocalDataUser().society_id!,
                      "emp_id":doGetLocalDataUser().emp_id!,
                      "complain_id":complainID,
                      "language_id":doGetLanguageId()]
        // getComplain
        debugPrint("param" , params)
        
        let request = AlamofireSingleTon.sharedInstance
        
        request.requestPost(serviceName: ServiceNameConstants.complainController, parameters: params) { (json, error) in
            self.hideProgress()
            
            if json != nil {
                
                do {
                    
                    let response = try JSONDecoder().decode(ComplainResponse.self, from:json!)
                    if response.status == "200" {
                        
                        self.CvComplain.reloadData()
        self.cvMaintenance.reloadData()
                    }else {
                        self.CvComplain.reloadData()
        self.cvMaintenance.reloadData()
                        //                        self.toast(message: response.message, type: .Faliure)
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
    
    @IBAction func onClickNotification(_ sender: Any) {
        let vc = self.storyboard?.instantiateViewController(withIdentifier: "idNotificationVC") as! NotificationVC
        pushVC(vc: vc)
    }
    
    @IBAction func onClickMyAssest(_ sender: Any) {
        let vc = self.storyboard?.instantiateViewController(withIdentifier: "idMyAssestVC") as! MyAssestVC
        self.navigationController?.pushViewController(vc, animated: true)
    }
    @IBAction func onClickUpcomingAssest(_ sender: Any) {
        let vc = self.storyboard?.instantiateViewController(withIdentifier: "idUpcomingAssestVC") as! UpcomingAssestVC
        self.navigationController?.pushViewController(vc, animated: true)
    }
    @IBAction func onClickCompleteAssest(_ sender: Any) {
        let vc = self.storyboard?.instantiateViewController(withIdentifier: "idCompletedAssestVC") as! CompletedAssestVC
        self.navigationController?.pushViewController(vc, animated: true)
    }
    @IBAction func onClickMissingAssest(_ sender: Any) {
        let vc = self.storyboard?.instantiateViewController(withIdentifier: "idMissedAssestVC") as! MissedAssestVC
        self.navigationController?.pushViewController(vc, animated: true)
    }
    
    
    @IBAction func onClickProfile(_ sender: Any) {
        let vc = self.storyboard?.instantiateViewController(withIdentifier: "idMyProfileVC") as! MyProfileVC
        vc.imgurl = imgProfileUrl
        vc.complainCategory = categoryArr
        vc.context = self
        vc.navtohome = {
            Utils.setLoginRootLocation()
        }
        vc.modalPresentationStyle = .fullScreen
            self.navigationController?.pushViewController(vc, animated: true)
    }
    func doGoToMember(menu_title : String) {
        let vc = UIStoryboard(name: "Main", bundle: nil).instantiateViewController(withIdentifier: "idDailogCompleteVC")as! DailogCompleteVC
        vc.modalPresentationStyle = .fullScreen
        self.navigationController?.pushViewController(vc, animated: true)
   }
    @IBAction func onClickShowComplain(_ sender: UIButton) {
        if sender.tag == 0{
            let vc = self.storyboard?.instantiateViewController(withIdentifier: "idComplainListVC") as! ComplainListVC
            vc.complainStatus = "0"
            vc.context = self
            vc.dialogType = .comeFromHome
            pushVC(vc: vc)
        }
        if sender.tag == 1{
            let vc = self.storyboard?.instantiateViewController(withIdentifier: "idComplainListVC") as! ComplainListVC
            vc.complainStatus = "1"
            vc.context = self
            vc.dialogType = .comeFromHome
            pushVC(vc: vc)
        }
        if sender.tag == 2{
            let vc = self.storyboard?.instantiateViewController(withIdentifier: "idComplainListVC") as! ComplainListVC
            vc.complainStatus = "2"
            vc.context = self
            vc.dialogType = .comeFromHome
            pushVC(vc: vc)
        }
        if sender.tag == 3{
            let vc = self.storyboard?.instantiateViewController(withIdentifier: "idComplainListVC") as! ComplainListVC
            vc.complainStatus = "3"
            vc.context = self
            vc.dialogType = .comeFromHome
            pushVC(vc: vc)
        }
    }
  
}



extension HomeVC : UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
       
        if collectionView == self.CvComplain {
            return filterComplainList.count
        }else{
            return MaintenanceArray.count
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        switch collectionView {
        case CvComplain:
        let data = filterComplainList[indexPath.row]
        let cellWithoutAudio = CvComplain.dequeueReusableCell(withReuseIdentifier: itemCell, for: indexPath)as! ComplainHomeCell
        Utils.setImageFromUrl(imageView: cellWithoutAudio.imgProfile, urlString: data.complain_photo, palceHolder: "user_default")
        cellWithoutAudio.lblComplainNo.text = data.complain_no
        cellWithoutAudio.lblDate.text = data.complain_date
        cellWithoutAudio.lblTitle.text = data.compalain_title
        cellWithoutAudio.lblCategory.text = data.complaint_category_view
        cellWithoutAudio.lbldesc.text = data.complain_description
        cellWithoutAudio.BtnRaiseBy.tag = indexPath.row
        cellWithoutAudio.BtnRaiseBy.addTarget(self, action: #selector(BtnRaiseBy(sender:)), for: .touchUpInside)
            
            cellWithoutAudio.btnhold.tag = indexPath.row
            cellWithoutAudio.btnhold.addTarget(self, action: #selector(BtnholdBy(sender:)), for: .touchUpInside)
        
        
        if data.complain_status == "3"{
            cellWithoutAudio.viewonhold.isHidden = false
            cellWithoutAudio.lblhold.text = " HOLD "
            cellWithoutAudio.lblhold.backgroundColor = ColorConstant.complaint_inprocess_text
            
            cellWithoutAudio.lblComplainTrack.text = "  IN PROGRESS"
            
            cellWithoutAudio.lblBtnCmpStatus.backgroundColor = ColorConstant.green
            cellWithoutAudio.lblComplainTrack.textColor = ColorConstant.complaint_inprocess_text
            cellWithoutAudio.lblComplainTrack.backgroundColor = ColorConstant.complaint_inprocess_text.withAlphaComponent(0.3)
            cellWithoutAudio.lblBtnCmpStatus.text = " CLOSE COMPLAIN "
            cellWithoutAudio.imgComplainTrack.image = UIImage(named: "open_complain")
        }else if data.complain_status == "0" {
            cellWithoutAudio.viewonhold.isHidden = true
            cellWithoutAudio.lblhold.text = " ONHOLD "
            cellWithoutAudio.lblComplainTrack.text = "  OPEN"
            cellWithoutAudio.lblComplainTrack.textColor = ColorConstant.green600
            cellWithoutAudio.lblComplainTrack.backgroundColor = ColorConstant.green600.withAlphaComponent(0.3)
            cellWithoutAudio.lblBtnCmpStatus.backgroundColor = ColorConstant.primaryColor
            cellWithoutAudio.lblBtnCmpStatus.text = " SET IN PROGRESS "
            cellWithoutAudio.imgComplainTrack.image = UIImage(named: "open_complain")
        }else if data.complain_status == "2" {
            cellWithoutAudio.viewonhold.isHidden = true
            cellWithoutAudio.lblhold.text = " ONHOLD "
            cellWithoutAudio.lblComplainTrack.text = "  REOPEN"
            cellWithoutAudio.lblComplainTrack.textColor = ColorConstant.yellow400
            cellWithoutAudio.lblComplainTrack.backgroundColor = ColorConstant.yellow400.withAlphaComponent(0.3)
            cellWithoutAudio.lblBtnCmpStatus.backgroundColor = ColorConstant.primaryColor
            cellWithoutAudio.lblBtnCmpStatus.text = " SET IN PROGRESS "
            cellWithoutAudio.imgComplainTrack.image = UIImage(named: "wip_complain")
        }
        return cellWithoutAudio
            
        case cvMaintenance:
           
            let data = MaintenanceArray[indexPath.row]
            let cellWithoutAudio = cvMaintenance.dequeueReusableCell(withReuseIdentifier: itemCell1, for: indexPath)as! MaintenanceHomeCell
           // cellWithoutAudio.context = context1
            cellWithoutAudio.delegate = self
            cellWithoutAudio.HeightCV.constant = CvMainHeight.constant
            cellWithoutAudio.lblLocation.text = data.assets_location
            cellWithoutAudio.lblNameAssest.text = data.assets_name
            cellWithoutAudio.lblTypeAssest.text = data.assets_category
            cellWithoutAudio.lblCompanyAssest.text = data.assets_brand_name
            cellWithoutAudio.scheduleArray = data.schedule
            cellWithoutAudio.tbvMaintenance.reloadData()
            Utils.setImageFromUrl(imageView: cellWithoutAudio.imgAssest, urlString: data.assets_file)
            return cellWithoutAudio
            
        default:
            debugPrint("error")
        }
        return UICollectionViewCell()
    }
    
    
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        switch collectionView {
        case CvComplain:
        let nextVC = self.storyboard?.instantiateViewController(withIdentifier: "idComplainDetailVC") as! ComplainDetailVC
               nextVC.complainDetailList = filterComplainList[indexPath.row]
               nextVC.context = self
               nextVC.strComplainID = filterComplainList[indexPath.row].user_id
       //        nextVC.blockStatus  = blockStatus
       //        nextVC.blockMessage  = blockMessage
               nextVC.dialogType = .comeFromHome
               navigationController?.pushViewController(nextVC, animated: true)
            
        case cvMaintenance:
            break;
        default:
            debugPrint("error")
        }
    }
    
    @objc func BtnholdBy(sender:UIButton){
        
        self.viewOnholdmain.isHidden = false
        let data = filterComplainList[sender.tag]
        
        self.isonholdcomplainID = data.complain_id
        
        
      
    
    }
    @objc func BtnRaiseBy(sender:UIButton){
        
        let data = filterComplainList[0]
        if data.complain_status == "3"{
            doCallReqForCloseComplainApi(complainID : data.complain_id)
        }else if data.complain_status == "0" {
            doCallSetInProgressComplainApi(complainID : data.complain_id)
        }else if data.complain_status == "2" {
            doCallSetInProgressComplainApi(complainID : data.complain_id)
    }
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {

        if collectionView == self.cvMaintenance {
            if MaintenanceArray[indexPath.row].schedule.count == 0{
                height = Double(330)
            }else{
                height = Double(300 + MaintenanceArray[indexPath.row].schedule.count * 230)
            }
            return CGSize(width: collectionView.frame.width, height: height)
        } else {
            return CGSize(width: collectionView.frame.width, height: collectionView.frame.height)
        }

        return CGSize()
    }
   
}


extension HomeVC : UIDocumentPickerDelegate{
    
    func documentPicker(_ controller: UIDocumentPickerViewController, didPickDocumentsAt urls: [URL]) {
        guard let myURL = urls.first else {
            return
        }
        self.fileUrl = myURL
        isSelectDoc = true
        ///  self.tfTenantAgreement.text = "\(myURL)"
        //  tfTenantAgreement.errorMessage = ""
        
        let fileType = myURL.pathExtension.lowercased()
        if fileType == "pdf" ||  fileType == "png" || fileType == "jpg" || fileType == "jpeg" || fileType == "doc" || fileType == "docx" {
            
            self.fileUrl = myURL
            
                //self.agreementImage.removeAll()
                self.fileAgreement.removeAll()
                self.fileAgreement.append(myURL)
               // heightOfTenentAgreement.constant = 30
                DispatchQueue.main.async {
                   // self.cvAgreement.reloadData()
                    
                    self.lblAttachment.text = myURL.absoluteString
                    
               
            }
        } else {
            self.showAlertMessage(title: "", msg: "File Format not support")
        }
        
       // debugPrint("selectType" , selectType)
       
    }
    
    func documentPickerWasCancelled(_ controller: UIDocumentPickerViewController) {
        controller.dismiss(animated: true, completion: nil)
    }
}
extension HomeVC: UITextViewDelegate {

    func textViewDidBeginEditing(_ textView: UITextView) {

        if !txtonholdrsn.text!.isEmpty && txtonholdrsn.text! == "Enter here*" {
            txtonholdrsn.text = ""
            txtonholdrsn.textColor = UIColor.black
        }
    }

    func textViewDidEndEditing(_ textView: UITextView) {
    
        if txtonholdrsn.text.isEmpty {
            txtonholdrsn.text = "Enter here*"
            txtonholdrsn.textColor = UIColor.lightGray
        }
    }
}
