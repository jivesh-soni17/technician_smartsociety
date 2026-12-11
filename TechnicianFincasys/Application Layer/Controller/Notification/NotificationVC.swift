//
//  NotificationVC.swift
//  TechnicianFincasys
//
//  Created by Amit Gohel on 01/11/21.
//

import UIKit

struct NotificationModule : Codable {
    let guard_notification_desc  : String? // "Rejected by h k (A-201)",
    let guard_notification_id  : String? // "845",
    let guard_notification_title  : String? // "Complaint closure request rejected",
    let guard_notification_date  : String? // "31 Oct 2021 01:39 AM",
    let click_action  : String? // "0",
    let employee_id  : String? // "19",
    let notification_logo  : String? // "https:\/\/dev.fincasys.com\/img\/app_icon\/ComplaintsNew.png"
}
struct NotificationResponse : Codable {
    let status : String? // "200",
    let read_status : String? // "0",
    let message : String? // "Get Data",
    let notification : [NotificationModule]!
}
class NotificationVC: BaseVC {

    @IBOutlet weak var tbvNotification: UITableView!
    @IBOutlet weak var noDataView: UIView!
    @IBOutlet weak var vwDelete: UIView!
    var notificationArr = [NotificationModule]()
    var itemCell = "NotificationCell"
    var context : HomeVC!
    override func viewDidLoad() {
        super.viewDidLoad()
        
        let nib = UINib(nibName: itemCell, bundle: nil)
        tbvNotification.delegate = self
        tbvNotification.dataSource = self
        tbvNotification.register(nib, forCellReuseIdentifier: itemCell)
        tbvNotification.estimatedRowHeight = UITableView.automaticDimension
        noDataView.isHidden = true
        doGetNotification()
    }
    
    @IBAction func onClickBack(_ sender: Any) {
        doPopBAck()
    }
    
    @IBAction func onClickDeleteAllNoti(_ sender: Any) {
        let alert = UIAlertController(title: "", message: "Are you sure delete ?", preferredStyle: .alert)
        alert.view.tintColor = ColorConstant.primaryColor
    
                let saveAction = UIAlertAction(title: "NO", style: .default, handler: {(action: UIAlertAction) -> Void in
                  
                    self.dismiss(animated: true, completion: nil)
                })
                
                let cancelAction = UIAlertAction(title: "YES", style: .default, handler: {(action: UIAlertAction) -> Void in
                    
                    self.doDeleteAllNotification()
                })
               
                alert.addAction(saveAction)
                alert.addAction(cancelAction)
                
                present(alert, animated: true, completion: nil)
        
    }
    func doGetNotification(){
        self.showProgress()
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
            self.hideProgress()
            
            if json != nil {
                
                do {
                    
                    let response = try JSONDecoder().decode(NotificationResponse.self, from:json!)
                    if response.status == "200" {
                        self.notificationArr = response.notification
                        self.tbvNotification.reloadData()
                        self.noDataView.isHidden = true
                    }else {
                        self.tbvNotification.reloadData()
                    }
                    if response.status == "201"{
                        self.vwDelete.isHidden = true
                        self.noDataView.isHidden = false
                        return
                    }
                    debugPrint(json as Any)
                } catch {
                    debugPrint("parse error")
                }
            }
        }
    }
    func doDeleteAllNotification(){
        self.showProgress()
        let params = ["key":ServiceNameConstants.API_KEY,
                      "DeleteUserNotificationAll":"DeleteUserNotificationAll",
                      "emp_id":doGetLocalDataUser().emp_id!,
                      "lng":doGetLanguageId()]
        // getComplain
        debugPrint("param" , params)
        
        let request = AlamofireSingleTon.sharedInstance
        
        request.requestPost(serviceName: ServiceNameConstants.complainController, parameters: params) { (json, error) in
            self.hideProgress()
            
            if json != nil {
                
                do {
                    
                    let response = try JSONDecoder().decode(NotificationResponse.self, from:json!)
                    if response.status == "200" {
                        self.notificationArr.removeAll()
                        self.noDataView.isHidden = false
                        self.toast(message: response.message, type: .Success)
                        self.tbvNotification.reloadData()
                    }else {
                        self.tbvNotification.reloadData()
                        //                        self.toast(message: response.message, type: .Faliure)
                    }
                    if response.status == "201"{
                        if response.notification.count == 0 {
                            self.vwDelete.isHidden = true
                        }
                        return
                    }
                    debugPrint(json as Any)
                } catch {
                    debugPrint("parse error")
                }
            }
        }
    }
    func doSingleDltNotification(NotificationId : String){
        self.showProgress()
        let params = ["key":ServiceNameConstants.API_KEY,
                      "DeleteUserNotification":"DeleteUserNotification",
                      "guard_notification_id":NotificationId,
                      "emp_id":doGetLocalDataUser().emp_id!,
                      "lng":doGetLanguageId()]
        // getComplain
        debugPrint("param" , params)
        
        let request = AlamofireSingleTon.sharedInstance
        
        request.requestPost(serviceName: ServiceNameConstants.complainController, parameters: params) { (json, error) in
            self.hideProgress()
            
            if json != nil {
                
                do {
                    
                    let response = try JSONDecoder().decode(NotificationResponse.self, from:json!)
                    if response.status == "200" {
                        self.doGetNotification()
                      //  self.tbvNotification.reloadData()
                    }else {
                        self.tbvNotification.reloadData()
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
extension NotificationVC : UITableViewDataSource, UITableViewDelegate{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return notificationArr.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        let cell = tbvNotification.dequeueReusableCell(withIdentifier: itemCell, for: indexPath) as! NotificationCell
        let data = notificationArr[indexPath.row]
        if ((data.guard_notification_title?.isEmptyOrWhitespace()) != nil){
            cell.lblComplainTitle.isHidden = false
            cell.lblComplainTitle.text = data.guard_notification_title
        }else{
            cell.lblComplainTitle.isHidden = true
        }
        if data.guard_notification_desc != ""{
            cell.lblComplainDes.isHidden = false
            cell.lblComplainDes.text = data.guard_notification_desc
        }else{
            cell.lblComplainDes.isHidden = true
        }
        if ((data.guard_notification_date?.isEmptyOrWhitespace()) != nil){
            cell.lblComplainDate.isHidden = false
            cell.lblComplainDate.text = data.guard_notification_date
        }else{
            cell.lblComplainDate.isHidden = true
        }
        
        Utils.setImageFromUrl(imageView: cell.imgNotification, urlString: data.notification_logo ?? "")
        cell.selectionStyle = .none
        
        cell.deleteClouser = {
            self.doSingleDltNotification(NotificationId: data.guard_notification_id ?? "")
            debugPrint(data.guard_notification_id!)
        }
        return cell
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        UITableView.automaticDimension
    }
    func tableView(_ tableView: UITableView, estimatedHeightForRowAt indexPath: IndexPath) -> CGFloat {
        UITableView.automaticDimension
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let vc = storyboard?.instantiateViewController(withIdentifier: "idComplainListVC")as! ComplainListVC
        vc.complainStatus = notificationArr[indexPath.row].click_action ?? ""
        vc.dialogType = .comeFromNotification
        vc.context1 = self
        pushVC(vc: vc)
       
    }
    
}

