//
//  ComplainListVC.swift
//  TechnicianFincasys
//
//  Created by Amit Gohel on 29/10/21.
//

import UIKit

class ComplainListVC: BaseVC {
    enum DialogType{
        case comeFromHome
        case comeFromNotification
    }
    @IBOutlet weak var noDataView: UIView!
    @IBOutlet weak var tbvComplainList: UITableView!
    let itemCell = "ComplainCell"
    var ComplainList = [ComplainModel]()
    var filterComplainList = [ComplainModel]()
    var appVersion = ""
    var phoneModel = ""
    var complainStatus = ""
    var ActionView = ""
    var context : HomeVC!
    var context1 : NotificationVC!
    var dialogType : DialogType = .comeFromHome
    override func viewDidLoad() {
        super.viewDidLoad()

        let nib = UINib(nibName: itemCell, bundle: nil)
        tbvComplainList.register(nib, forCellReuseIdentifier: itemCell)
        tbvComplainList.delegate = self
        tbvComplainList.dataSource = self
        // Do any additional setup after loading the view.
        doCallGetComplainApi()
        addRefreshControlTo(tableView:tbvComplainList)
    }
    override func fetchNewDataOnRefresh() {
        self.refreshControl.beginRefreshing()
        self.filterComplainList.removeAll()
        self.tbvComplainList.reloadData()
        self.doCallGetComplainApi()
        self.refreshControl.endRefreshing()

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
    func doCallGetComplainApi(){
        
        self.showProgress()
        let params = ["key":ServiceNameConstants.API_KEY,
                      "getComplainNew":"getComplainNew",
                      "society_id":doGetLocalDataUser().society_id!,
                      "complain_status":complainStatus,
                      "language_id":doGetLanguageId(),
                      "emp_id":doGetLocalDataUser().emp_id!]
        // getComplain
        debugPrint("param" , params)
        
        let request = AlamofireSingleTon.sharedInstance
        
        request.requestPost(serviceName: ServiceNameConstants.complainController, parameters: params) { (json, error) in
            self.hideProgress()
            
            if json != nil {
                
                do {
                    
                    let response = try JSONDecoder().decode(ComplainResponse.self, from:json!)
                    if  response.status == "200" {
                        self.filterComplainList.removeAll()
                        if let compArr = response.complain{
                            self.ComplainList = compArr
                            self.filterComplainList = compArr
                        }
                        self.tbvComplainList.reloadData()
                        if self.filterComplainList.count >= 1{
                            self.noDataView.isHidden = true
                        }else{
                            self.noDataView.isHidden = false
                        }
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
                        self.ComplainList.removeAll()
                        self.filterComplainList.removeAll()
//                        self.SearchView.isHidden = true
//                        self.viewNoData.isHidden = false
                        self.tbvComplainList.reloadData()
                        //                        self.toast(message: response.message, type: .Faliure)
                    }
                    debugPrint(json as Any)
                } catch {
                    debugPrint("parse error")
                }
            }
        }
    }
  
    @IBAction func onClickBack(_ sender: Any) {
        if dialogType == .comeFromHome{
            self.context.doCallGetComplainApi()
            self.doPopBAck()
        }
        if dialogType == .comeFromNotification{
            self.doPopBAck()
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
                        self.tbvComplainList.reloadData()
                    }else {
                        self.tbvComplainList.reloadData()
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
                        self.tbvComplainList.reloadData()
                    }else {
                        self.tbvComplainList.reloadData()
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
                        
                        self.tbvComplainList.reloadData()
                    }else {
                        self.tbvComplainList.reloadData()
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
}
extension ComplainListVC : UITableViewDelegate,UITableViewDataSource,ComplainCellDelegate {
    func doGiveRating(indexpath: IndexPath) {
        
//        if filterComplainList[indexpath.row].user_id != doGetLocalDataUser().userID {
//
//            return
//        }
//
//        let screenwidth = UIScreen.main.bounds.width
//        let screenheight = UIScreen.main.bounds.height
//       // let vc = storyboardConstants.complain.instantiateViewController(withIdentifier: "idComplainFeedbackDialogVC")as!ComplainFeedbackDialogVC
//        let vc = ComplainFeedbackDialogVC()
//        vc.data = filterComplainList[indexpath.row]
//        vc.context = self
//        let popupVC = PopupViewController(contentController:vc , popupWidth: screenwidth  , popupHeight: screenheight)
//        popupVC.backgroundAlpha = 0.8
//        popupVC.backgroundColor = .black
//        popupVC.shadowEnabled = true
//        popupVC.canTapOutsideToDismiss = true
//        present(popupVC, animated: true)
    }
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
//        if filterComplainList.count == 0{
//            self.SearchView.isHidden = true
//        }
        return filterComplainList.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let data = filterComplainList[indexPath.row]
        let cellWithoutAudio = tbvComplainList.dequeueReusableCell(withIdentifier: itemCell, for: indexPath)as! ComplainCell

        cellWithoutAudio.lblCompainNo.text = data.complain_no
        cellWithoutAudio.lblCompainNo.cornerRadius = 5
        cellWithoutAudio.indexPath = indexPath
        cellWithoutAudio.delegate = self
        cellWithoutAudio.viewOfRating.settings.fillMode = .half
        cellWithoutAudio.actionView.isHidden = true
//        cellWithoutAudio.lblStatusTitle.text = doGetValueLanguage(forKey: "status")  + ":"
//        cellWithoutAudio.lblCategoryTitle.text = doGetValueLanguage(forKey: "category")  + ":"
//        cellWithoutAudio.lblComplainTitle.text = doGetValueLanguage(forKey: "title")  + ":"
//        cellWithoutAudio.lblDescriptionTitle.text = doGetValueLanguage(forKey: "description_colon") + ":"
//        cellWithoutAudio.lblAdminMsg.text = doGetValueLanguage(forKey: "admin_message")
        
        
        if data.complain_status == "0"{
            cellWithoutAudio.mainViewOfRating.isHidden = true
            cellWithoutAudio.lblCmpStatus.text =  data.complain_status_view + " "
            cellWithoutAudio.lblCmpStatus.textColor = ColorConstant.complaint_open_text
            cellWithoutAudio.lblCmpStatus.backgroundColor = ColorConstant.complaint_open
            //cellWithoutAudio.mainViewOfRating.isHidden = true
            cellWithoutAudio.actionView.isHidden = false
            cellWithoutAudio.lblComplainStatus.text = "SET IN PROGRESS"
            cellWithoutAudio.actionClouser = {
                let compID = data.complain_id
                self.doCallSetInProgressComplainApi(complainID: compID)
            }
        }else if data.complain_status == "1"{
            cellWithoutAudio.mainViewOfRating.isHidden = false
            debugPrint("star rating is-"+data.rating_star)
            if data.rating_star != ""{
                cellWithoutAudio.viewOfRating.rating = Double(data.rating_star)!
            }else{
                cellWithoutAudio.viewOfRating.rating = 0.0
            }
            cellWithoutAudio.lblCmpStatus.text =  data.complain_status_view + " "
            cellWithoutAudio.lblCmpStatus.textColor = ColorConstant.complaint_reopen_text
            cellWithoutAudio.lblCmpStatus.backgroundColor = ColorConstant.complaint_reopen
            cellWithoutAudio.actionView.isHidden = true
        }else if data.complain_status == "2"{
            cellWithoutAudio.mainViewOfRating.isHidden = true
            cellWithoutAudio.lblCmpStatus.text =  data.complain_status_view + " "
            cellWithoutAudio.lblCmpStatus.textColor = ColorConstant.complaint_open_text
            cellWithoutAudio.lblCmpStatus.backgroundColor = ColorConstant.complaint_open
            cellWithoutAudio.actionView.isHidden = false
        }else if data.complain_status == "3"{
            cellWithoutAudio.mainViewOfRating.isHidden = true
            cellWithoutAudio.lblCmpStatus.text =  data.complain_status_view + " "
            cellWithoutAudio.lblCmpStatus.textColor = ColorConstant.complaint_inprocess_text
            cellWithoutAudio.lblCmpStatus.backgroundColor = ColorConstant.complaint_inprocess
            cellWithoutAudio.actionView.isHidden = false
            cellWithoutAudio.lblComplainStatus.text = "REQUEST FOR CLOSE"
            if data.auto_close == true{
                let compID = data.complain_id
                self.doCallReqForAutoCloseComplainApi(complainID: compID)
            }
            cellWithoutAudio.actionClouser = {
                let compID = data.complain_id
                self.doCallReqForCloseComplainApi(complainID: compID)
            }
        }
       
        cellWithoutAudio.lblCmpDate.text = data.complain_date
        //        cellWithoutAudio.lblCmpDesc.text = data.complainDescription
        //        cellWithoutAudio.lblCmpDesc.text = ""
        cellWithoutAudio.lblCmpTitle.text = data.compalain_title
        cellWithoutAudio.lblCategory.text =    data.complaint_category_view
        
        if data.complain_review_msg != "" && data.complain_review_msg != ""{
            cellWithoutAudio.lblCmpAdminMsg.text = data.complain_review_msg
            cellWithoutAudio.viewAdminReply.isHidden = false
            cellWithoutAudio.heightOfDashView.constant = 28
            cellWithoutAudio.heightOflblAdminReply.constant = 18
        }else{
            cellWithoutAudio.heightOfDashView.constant = 0
            cellWithoutAudio.heightOflblAdmin.constant = 0
            cellWithoutAudio.lblCmpAdminMsg.text = ""
            // cellWithoutAudio.constaintHieghtAdminMessage.constant = 0
            cellWithoutAudio.viewAdminReply.isHidden = true
        }
       
        cellWithoutAudio.deleteBtn.tag = indexPath.row
        //cellWithoutAudio.deleteBtn.addTarget(self, action: #selector(btnDeleteTapped(sender:)), for: .touchUpInside)
        
        cellWithoutAudio.selectionStyle = .none
        cellWithoutAudio.lbDesc.text = data.complain_description
        
        cellWithoutAudio.bTapDesc.tag = indexPath.row
        //cellWithoutAudio.bTapDesc.addTarget(self, action: #selector(tapMoreDesciption(sender:)), for: .touchUpInside)
        
//        if data.user_id == doGetLocalDataUser().emp_id
//        {
//            cellWithoutAudio.viewOfRating.isHidden = false
//            cellWithoutAudio.viewDelete.isHidden = false
//        }else
//        {
//            cellWithoutAudio.viewOfRating.isHidden = false
//            cellWithoutAudio.viewDelete.isHidden = true
//        }
        
        return cellWithoutAudio
        
        
    }
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return UITableView.automaticDimension
        
    }
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let nextVC = self.storyboard?.instantiateViewController(withIdentifier: "idComplainDetailVC") as! ComplainDetailVC
        nextVC.complainDetailList = filterComplainList[indexPath.row]
        nextVC.complainList = self
        nextVC.strComplainID = filterComplainList[indexPath.row].user_id
//        nextVC.blockStatus  = blockStatus
//        nextVC.blockMessage  = blockMessage
        nextVC.dialogType = .comeFromDetailScreen
        navigationController?.pushViewController(nextVC, animated: true)
    }

}
