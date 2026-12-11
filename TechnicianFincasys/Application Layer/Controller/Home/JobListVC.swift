//
//  JobListVC.swift
//  TechnicianFincasys
//
//  Created by CHPL 3 on 03/01/23.
//

import UIKit

struct ComplainstatusResponse: Codable {
    let status: String
    let complain: [Complain]
    let message: String
}

// MARK: - Complain
struct Complain: Codable {
    let complainID, complaintCategoryView, compalainTitle, complainStatus: String
    let autoClose: Bool
    let complainStatusView, feedbackMsg, complainDescription, complainAssingTo: String
    let societyID, userFullName, complainNo, complainReviewMsg: String
    let track: [Track]?
    let userID, ratingStar, complainDate, technician: String
    let complaintCategory: String
    let complainReviewMsgDate: String?

    enum CodingKeys: String, CodingKey {
        case complainID = "complain_id"
        case complaintCategoryView = "complaint_category_view"
        case compalainTitle = "compalain_title"
        case complainStatus = "complain_status"
        case autoClose = "auto_close"
        case complainStatusView = "complain_status_view"
        case feedbackMsg = "feedback_msg"
        case complainDescription = "complain_description"
        case complainAssingTo = "complain_assing_to"
        case societyID = "society_id"
        case userFullName = "user_full_name"
        case complainNo = "complain_no"
        case complainReviewMsg = "complain_review_msg"
        case track
        case userID = "user_id"
        case ratingStar = "rating_star"
        case complainDate = "complain_date"
        case technician
        case complaintCategory = "complaint_category"
        case complainReviewMsgDate = "complain_review_msg_date"
    }
}

class JobListVC: BaseVC {

    @IBOutlet weak var txtonholdrsn: UITextView!
    @IBOutlet weak var viewOnholdmain: UIView!
    var isonholdcomplainID = ""
    
    let itemCell = "ComplainHomeCell"
    var complainStatus = ""
    var ComplainList = [Complain]()
    
    @IBOutlet weak var viewnodata: UIView!
    @IBOutlet weak var cvlist: UICollectionView!
    override func viewDidLoad() {
        
        super.viewDidLoad()
        
        txtonholdrsn.delegate = self    // Give TextViewMessage delegate Method
           
        txtonholdrsn.text = "Enter here*"
        txtonholdrsn.textColor = UIColor.lightGray
        viewOnholdmain.isHidden = true
        
        let nib = UINib(nibName: itemCell, bundle: nil)
        cvlist.register(nib, forCellWithReuseIdentifier: itemCell)
        cvlist.delegate = self
        cvlist.dataSource = self
        self.doCallGetComplainApi()

        // Do any additional setup after loading the view.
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
        }
        else{
            doCallSetOnholdComplainApi(complainID :self.isonholdcomplainID )
        }
        
       
        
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
                    
                    let response = try JSONDecoder().decode(ComplainstatusResponse.self, from:json!)
                    if  response.status == "200" {
                      
                      
                            
                        self.ComplainList = response.complain
                           
                       
                        self.cvlist.reloadData()
                        if self.ComplainList.count >= 1{
                            self.viewnodata.isHidden = true
                        }else{
                            self.viewnodata.isHidden = false
                        }

                    }else {
                        self.ComplainList.removeAll()
                      
                        self.cvlist.reloadData()
                        if self.ComplainList.count >= 1{
                            self.viewnodata.isHidden = true
                        }else{
                            self.viewnodata.isHidden = false
                        }
                        //                        self.toast(message: response.message, type: .Faliure)
                    }
                    debugPrint(json as Any)
                } catch {
                    self.ComplainList.removeAll()
                  
                    self.cvlist.reloadData()
                    if self.ComplainList.count >= 1{
                        self.viewnodata.isHidden = true
                    }else{
                        self.viewnodata.isHidden = false
                    }
                    debugPrint("parse error")
                }
            }
        }
    }
    @IBAction func btnBackAction(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    
    func doCallSetOnholdComplainApi(complainID : String){
        self.showProgress()
        let params = ["key":ServiceNameConstants.API_KEY,
                      "closeComplainAuto":"closeComplainAuto",
                      "society_id":doGetLocalDataUser().society_id!,
                      "emp_id":doGetLocalDataUser().emp_id!,
                      "complain_id":complainID,
                      "on_hold":"1",
                     // "hold_msg":self.txtonholdrsn.text!,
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
                    }else {
                          self.toast(message: response.message, type: .Faliure)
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
                    }else {
                             self.toast(message: response.message, type: .Faliure)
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
                        self.doCallGetComplainApi()
                    }else {
           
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

extension JobListVC : UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
       
        
            return ComplainList.count
       
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
       
        let data = ComplainList[indexPath.row]
        let cellWithoutAudio = cvlist.dequeueReusableCell(withReuseIdentifier: itemCell, for: indexPath)as! ComplainHomeCell
//        Utils.setImageFromUrl(imageView: cellWithoutAudio.imgProfile, urlString: data.complai, palceHolder: "user_default")
        cellWithoutAudio.lblComplainNo.text = data.complainNo
        cellWithoutAudio.lblDate.text = data.complainDate
        cellWithoutAudio.lblTitle.text = data.compalainTitle
        cellWithoutAudio.lblCategory.text = data.complaintCategoryView
        cellWithoutAudio.lbldesc.text = data.complainDescription
        cellWithoutAudio.BtnRaiseBy.tag = indexPath.row
        cellWithoutAudio.BtnRaiseBy.addTarget(self, action: #selector(BtnRaiseBy(sender:)), for: .touchUpInside)
            
            cellWithoutAudio.btnhold.tag = indexPath.row
            cellWithoutAudio.btnhold.addTarget(self, action: #selector(BtnholdBy(sender:)), for: .touchUpInside)
        
        cellWithoutAudio.viewonhold.isHidden = false
        if data.complainStatus == "1"{
       
           
            
            cellWithoutAudio.lblComplainTrack.text = "  CLOSED  "
            
//            cellWithoutAudio.lblBtnCmpStatus.backgroundColor = ColorConstant.red400
            cellWithoutAudio.lblComplainTrack.textColor = ColorConstant.rejected
            cellWithoutAudio.lblComplainTrack.backgroundColor = ColorConstant.red400.withAlphaComponent(0.3)
            cellWithoutAudio.lblBtnCmpStatus.text = " REQUEST FOR CLOSE "
            cellWithoutAudio.imgComplainTrack.image = UIImage(named: "open_complain")
            cellWithoutAudio.viewonhold.isHidden = true
            cellWithoutAudio.viewsetonprogress.isHidden = true
            cellWithoutAudio.HeightConstsetonprogress.constant = 0
            cellWithoutAudio.HeightConstHoldview.constant = 0
        }
        else if data.complainStatus == "3"{
            cellWithoutAudio.HeightConstsetonprogress.constant = 35
            cellWithoutAudio.HeightConstHoldview.constant = 35
            cellWithoutAudio.viewsetonprogress.isHidden = false
            cellWithoutAudio.viewonhold.isHidden = false
            cellWithoutAudio.lblhold.text = " HOLD "
            cellWithoutAudio.lblhold.backgroundColor = ColorConstant.complaint_inprocess_text
            
            cellWithoutAudio.lblComplainTrack.text = "  IN PROGRESS  "
            
            cellWithoutAudio.lblBtnCmpStatus.backgroundColor = ColorConstant.green
            cellWithoutAudio.lblComplainTrack.textColor = ColorConstant.complaint_inprocess_text
            cellWithoutAudio.lblComplainTrack.backgroundColor = ColorConstant.complaint_inprocess_text.withAlphaComponent(0.3)
            cellWithoutAudio.lblBtnCmpStatus.text = " CLOSE COMPLAIN "
            cellWithoutAudio.imgComplainTrack.image = UIImage(named: "open_complain")
        }else if data.complainStatus == "0" {
            cellWithoutAudio.HeightConstsetonprogress.constant = 35
            cellWithoutAudio.HeightConstHoldview.constant = 35
            cellWithoutAudio.viewsetonprogress.isHidden = false
            cellWithoutAudio.viewonhold.isHidden = true
            cellWithoutAudio.lblhold.text = " ONHOLD "
            cellWithoutAudio.lblComplainTrack.text = "  OPEN  "
            cellWithoutAudio.lblComplainTrack.textColor = ColorConstant.green600
            cellWithoutAudio.lblComplainTrack.backgroundColor = ColorConstant.green600.withAlphaComponent(0.3)
            cellWithoutAudio.lblBtnCmpStatus.backgroundColor = ColorConstant.primaryColor
            cellWithoutAudio.lblBtnCmpStatus.text = " SET IN PROGRESS "
            cellWithoutAudio.imgComplainTrack.image = UIImage(named: "open_complain")
        }else if data.complainStatus == "2" {
            cellWithoutAudio.HeightConstsetonprogress.constant = 35
            cellWithoutAudio.HeightConstHoldview.constant = 35
            cellWithoutAudio.viewonhold.isHidden = true
            cellWithoutAudio.lblhold.text = " ONHOLD "
            cellWithoutAudio.lblComplainTrack.text = "  REOPEN  "
            cellWithoutAudio.lblComplainTrack.textColor = ColorConstant.yellow400
            cellWithoutAudio.lblComplainTrack.backgroundColor = ColorConstant.yellow400.withAlphaComponent(0.3)
            cellWithoutAudio.lblBtnCmpStatus.backgroundColor = ColorConstant.primaryColor
            cellWithoutAudio.lblBtnCmpStatus.text = " SET IN PROGRESS "
            cellWithoutAudio.imgComplainTrack.image = UIImage(named: "wip_complain")
        }
        else if data.complainStatus == "4" {
            cellWithoutAudio.HeightConstsetonprogress.constant = 35
            cellWithoutAudio.HeightConstHoldview.constant = 35
            cellWithoutAudio.viewsetonprogress.isHidden = false
            cellWithoutAudio.viewonhold.isHidden = true
            cellWithoutAudio.lblhold.text = " HOLD "
            cellWithoutAudio.lblhold.backgroundColor = ColorConstant.complaint_inprocess_text
            
            cellWithoutAudio.lblComplainTrack.text = "  HOLD  "
            
            cellWithoutAudio.lblBtnCmpStatus.backgroundColor = ColorConstant.primaryColor
            cellWithoutAudio.lblComplainTrack.textColor = UIColor.white
            cellWithoutAudio.lblComplainTrack.backgroundColor = ColorConstant.green
            cellWithoutAudio.lblBtnCmpStatus.text = " SET IN PROGRESS "
            cellWithoutAudio.imgComplainTrack.image = UIImage(named: "open_complain")
        }
      
        return cellWithoutAudio
       
    }
    
    
    
//    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
//
//        let nextVC = self.storyboard?.instantiateViewController(withIdentifier: "idComplainDetailVC") as! ComplainDetailVC
//               nextVC.complainDetailList = filterComplainList[indexPath.row]
//               nextVC.context = self
//               nextVC.strComplainID = filterComplainList[indexPath.row].user_id
//       //        nextVC.blockStatus  = blockStatus
//       //        nextVC.blockMessage  = blockMessage
//               nextVC.dialogType = .comeFromHome
//               navigationController?.pushViewController(nextVC, animated: true)
//
//
//    }
    
    @objc func BtnholdBy(sender:UIButton){
        
        self.viewOnholdmain.isHidden = false
        let data = ComplainList[sender.tag]

        self.isonholdcomplainID = data.complainID
        
        
      
    
    }
    @objc func BtnRaiseBy(sender:UIButton){

        let data = ComplainList[sender.tag]
        if data.complainStatus == "3"{
            doCallReqForCloseComplainApi(complainID : data.complainID)
        }else if data.complainStatus == "0" {
            doCallSetInProgressComplainApi(complainID : data.complainID)
        }else if data.complainStatus == "2" {
            doCallSetInProgressComplainApi(complainID : data.complainID)
    }
    }
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let data = ComplainList[indexPath.row]
        if data.complainStatus == "1"{
            return CGSize(width: collectionView.frame.width, height:180)
        }else{
            return CGSize(width: collectionView.frame.width, height:218 )
        }
       
    }
   
}
extension JobListVC: UITextViewDelegate {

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
