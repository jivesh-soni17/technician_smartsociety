//
//  EditComplainVC.swift
//  Finca
//
//  Created by Silverwing Technologies on 11/03/20.
//  Copyright © 2020 anjali. All rights reserved.
//

import UIKit
import AVFoundation
import DropDown

class EditComplainVC: BaseVC {
    var recordingLimit = ""
    var selctedCatId = ""
    var audioRecorder: AVAudioRecorder!
    var audioPlayer : AVAudioPlayer!
    var meterTimer:Timer!
    var isAudioRecordingGranted: Bool!
    var isRecording = false
    var isPlaying = false
    var fileURl : URL!
    var dropdown = DropDown()
    var isPickerHidden = true
    var selectedIndex = 0
    var complainDetailList : ComplainModel!
    var complainCatList = [ComplainCategory]()
    var flagForEditing = false
    var status = "0"
    var complainStatus = [complainStatusModel]()
    var audio_duration = 0
    var complainID = ""
    @IBOutlet weak var lblAudioPathName: UILabel!
    @IBOutlet weak var viewRecordedAudio: UIView!
    @IBOutlet weak var btnChooseImage: UIButton!
    @IBOutlet var lblHradingCNNo: UILabel!
    @IBOutlet weak var imgComplaint: UIImageView!
    @IBOutlet var tfComplainMessage: UITextField!
    @IBOutlet var lblComplainTitle: UILabel!
    @IBOutlet weak var tfCompainDesc: UITextField!
    @IBOutlet weak var tfViewComplainDescriptioHeightConstraint: NSLayoutConstraint!
    @IBOutlet weak var tfViewComplainTitleHeightConstraint: NSLayoutConstraint!
    @IBOutlet var recordingTimeLabel: UILabel!
    @IBOutlet var record_btn_ref: UIButton!
    @IBOutlet var play_btn_ref: UIButton!
    @IBOutlet weak var viewPicker: UIView!
    @IBOutlet weak var imgRecordAudioBtn: UIImageView!
    @IBOutlet weak var pickerView: UIPickerView!
    @IBOutlet weak var lblCategory: UILabel!
    @IBOutlet var lblComplainDesc: UILabel!
    @IBOutlet var bubbleViews : [UIView]!
    @IBOutlet weak var viewOfBlink: UIView!
    
    @IBOutlet weak var btnSaveComplain: UIButton!
    @IBOutlet weak var lblRecordAudio: UILabel!
    @IBOutlet weak var btnDonePickerView: UIButton!
    var category = [String]()
    override func viewDidLoad() {
        super.viewDidLoad()
        viewOfBlink.isHidden = true
        lblCategory.text! = "Reply"
        //lblHradingCNNo.text = complainDetailList.complain_no
        lblHradingCNNo.text = complainDetailList.complain_no+"- edit"
        lblComplainTitle.text = complainDetailList.complaint_category_view
        lblComplainDesc.text = complainDetailList.compalain_title
        
        lblComplainTitle.textColor = .black
        lblComplainDesc.textColor = .black
        tfCompainDesc.textColor = .black
       // tfCompainDesc.text = complainDetailList.complainDescription

        doneButtonOnKeyboard(textField: tfCompainDesc)

        tfCompainDesc.delegate = self

        check_record_permission()

        if flagForEditing{
            Utils.setImageFromUrl(imageView: imgComplaint, urlString: complainDetailList.track![0].complainsTrackImg, palceHolder: "addphotos")
            tfCompainDesc.text = complainDetailList.complain_description
        }
        pickerView.delegate = self
        pickerView.dataSource = self
        viewPicker.isHidden = true
        for item in complainStatus{
            self.category.append(item.status)
        }
        lblHradingCNNo.text = "\(complainDetailList.complain_no) edit complain"
        lblRecordAudio.text = "Record audio"
        btnSaveComplain.setTitle("SAVE", for: .normal)
    }

    @IBAction func btnCategorySelect(_ sender: UIButton) {
        //category.removeAll()
        
        dropdown.anchorView = lblCategory
        dropdown.dataSource = category
        dropdown.selectionAction = { [unowned self] (index: Int, item: String) in
            self.lblCategory.text = item
            if item == "Reply"{
                self.status = "0"
            }else if item == "Reopen"{
                self.status = "2"
            }else if item == "Close"{
                self.status = "1"
            }
            //self.selctedCatId = self.doGetIdfromCategoryName(catName: item)
        }
        dropdown.show()
    }
    
    override func viewWillDisappear(_ animated: Bool) {
        NotificationCenter.default.removeObserver(self)
    }

    //MARK:- AUDIO RECORDING MODULE
    func check_record_permission()
    {
        switch AVAudioSession.sharedInstance().recordPermission {
        case AVAudioSession.RecordPermission.granted:
            isAudioRecordingGranted = true
            break
        case AVAudioSession.RecordPermission.denied:
            isAudioRecordingGranted = false
            break
        case AVAudioSession.RecordPermission.undetermined:
            AVAudioSession.sharedInstance().requestRecordPermission({ (allowed) in
                if allowed {
                    self.isAudioRecordingGranted = true
                } else {
                    self.isAudioRecordingGranted = false
                }
            })
            break
        default:
            break
        }
    }
    
    func getDocumentsDirectory() -> URL
    {
        let paths = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)
        let documentsDirectory = paths[0]
        return documentsDirectory
    }
    
    func getFileUrl() -> URL
    {
        let filename = "\(Date().generateCurrentTimeStamp()).m4a"
        let filePath = getDocumentsDirectory().appendingPathComponent(filename)
        return filePath
    }

    func setup_recorder()
    {
        if checkMicroPhonePermssion()
        {
            let session = AVAudioSession.sharedInstance()
            do
            {
                let durtion = audio_duration / 1000
                try session.setCategory(AVAudioSession.Category.playAndRecord, options: AVAudioSession.CategoryOptions.mixWithOthers)
                try session.setActive(true)
                let settings = [
                    AVFormatIDKey: Int(kAudioFormatMPEG4AAC),
                    AVSampleRateKey: 44100,
                    AVNumberOfChannelsKey: 2,
                    AVEncoderAudioQualityKey:AVAudioQuality.high.rawValue
                ]
                let url = getFileUrl()
                audioRecorder = try AVAudioRecorder(url:url , settings: settings)
                self.fileURl = url
                audioRecorder.delegate = self
                audioRecorder.isMeteringEnabled = true
                audioRecorder.record(forDuration: TimeInterval(durtion))
                audioRecorder.prepareToRecord()
                viewOfBlink.isHidden = false
            }
            catch let error {
                display_alert(msg_title: "Error", msg_desc: error.localizedDescription, action_title: "OK")
            }
        }
    }
    
    func display_alert(msg_title : String , msg_desc : String ,action_title : String)
    {
        let ac = UIAlertController(title: msg_title, message: msg_desc, preferredStyle: .alert)
        ac.addAction(UIAlertAction(title: action_title, style: .default)
        {
            (result : UIAlertAction) -> Void in
            _ = self.navigationController?.popViewController(animated: true)
        })
        present(ac, animated: true)
    }
    
    @IBAction func start_recording(_ sender: UIButton)
    {
        
        if(isRecording)
        {
            finishAudioRecording(success: true)
            imgRecordAudioBtn.image = UIImage(named: "mic_on")
            //            record_btn_ref.setTitle("Record", for: .normal)
            //            play_btn_ref.isEnabled = true
            isRecording = false
            viewOfBlink.isHidden = true
        }
        else
        {

            setup_recorder()
            UIView.animate(withDuration: 1.0, delay: 0.0, options: [.repeat , UIView.AnimationOptions.curveEaseOut], animations: {
                if  self.viewOfBlink.alpha == 0.0 {
                    debugPrint("0.0")
                    self.viewOfBlink.alpha = 1.0
                } else {
                    debugPrint("1.0")
                    self.viewOfBlink.alpha = 0.0
                }
            }, completion: nil)
            imgRecordAudioBtn.image = UIImage(named: "mic_off")
            if checkMicroPhonePermssion() {
                audioRecorder.record()
                
            }
            meterTimer = Timer.scheduledTimer(timeInterval: 0.1, target:self, selector:#selector(self.updateAudioMeter(timer:)), userInfo:nil, repeats:true)
            //            record_btn_ref.setTitle("Stop", for: .normal)
            //            play_btn_ref.isEnabled = false
            isRecording = true
        }
    }
    
    @objc func updateAudioMeter(timer: Timer)
    {
        if checkMicroPhonePermssion() {
            if audioRecorder.isRecording
            {
                let min = Int(audioRecorder.currentTime / 60)
                let sec = Int(audioRecorder.currentTime.truncatingRemainder(dividingBy: 60))
                let totalTimeString = String(format: "%02d:%02d",min, sec)
                recordingTimeLabel.text = totalTimeString
                audioRecorder.updateMeters()
            } else {
                finishAudioRecording(success: true)
            }
        }
        
    }
    
    func finishAudioRecording(success: Bool)
    {
        if success
        {
            imgRecordAudioBtn.image = UIImage(named: "mic_on")
            isRecording = false
            audioRecorder.stop()
            audioRecorder = nil
            meterTimer.invalidate()
            //self.lblAudioPathName.text = self.fileURl.localizedName
            self.viewRecordedAudio.isHidden = false
            debugPrint("recorded successfully.")
            self.viewOfBlink.isHidden = true
        }
        else
        {
            self.viewOfBlink.isHidden = true
            display_alert(msg_title: "Error", msg_desc: "Recording failed.", action_title: "OK")
        }
    }

    func doGetIdfromCategoryName(catName:String!) -> String! {
        var catid = ""
        for item in complainCatList{
            if item.categoryName == catName{
                catid = item.complaintCategoryID
            }
        }
        return catid
    }

    @IBAction func btnChooseImage(_ sender: UIButton) {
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

    @IBAction func btnSaveComplain(_ sender: Any) {
        
        
        if doValidate(){
            doCallEditComplainAPi()
            
        }
    }
    
    func doValidate()->Bool{
        if fileURl == nil{
            if (tfCompainDesc.text?.isEmptyOrWhitespace())!{
                showAlertMessage(title: "", msg: "Enter Valid Message")
                return false
            }
        }

        if isRecording {
            showAlertMessage(title: "", msg: "Please stop audio recording")
            return false
        }
        return true
    }

    @IBAction func btnBack(_ sender: Any) {
        self.navigationController?.popViewController(animated: true)
    }
    
    func checkMicroPhonePermssion() -> Bool {
        var isPermision = true
        
        switch AVAudioSession.sharedInstance().recordPermission {
        case AVAudioSession.RecordPermission.granted:
            debugPrint("Permission granted")
            isPermision = true
        case AVAudioSession.RecordPermission.denied:
            debugPrint("Pemission denied")
            // UIApplication.shared.open(URL(string: UIApplication.openSettingsURLString)!)
            openPermision()
            isPermision = false
            
        case AVAudioSession.RecordPermission.undetermined:
            debugPrint("Request permission here")
            //UIApplication.shared.open(URL(string: UIApplication.openSettingsURLString)!)
            openPermision()
            isPermision = false
        default:
            break
        }
        return isPermision
        
    }

    func openPermision() {
        let ac = UIAlertController(title: "", message: "Please access micro phone permission", preferredStyle: .alert)
        ac.addAction(UIAlertAction(title: "OK", style: .default)
        {
            (result : UIAlertAction) -> Void in
            UIApplication.shared.open(URL(string: UIApplication.openSettingsURLString)!)
        })
        ac.addAction(UIAlertAction(title: "Cancel", style: .default)
        {
            (result : UIAlertAction) -> Void in
            ac.dismiss(animated: true, completion: nil)
        })
        present(ac, animated: true)
    }

    override func onClickDone() {
        self.doPopBAck()
        
    }
    func doCallEditComplainAPi(){
     
        var imageData : UIImage? = nil
       // imageData = imgComplaint.image
        if UIImage(named: "newphoto")?.cgImage != imgComplaint.image?.cgImage{
            imageData = imgComplaint.image
        }
        self.showProgress()
        let params = ["replyComplain":"replyComplain",
                      "society_id":doGetLocalDataUser().society_id!,
                      "complain_id" : complainDetailList.complain_id,
                      "compalain_title":complainDetailList.compalain_title,
                      "complain_category":complainDetailList.complaint_category,
                      "complain_review_msg":tfComplainMessage.text!,
                      "complaint_status":status,
                      "emp_id":doGetLocalDataUser().emp_id!,
                      "user_id":complainDetailList.user_id,
                      "unit_id":complainDetailList.complain_assing_to,
                      "user_name":doGetLocalDataUser().emp_name!,
                      "complain_no":complainDetailList.complain_no,
                      "language_id":doGetLanguageId()]
        
        let request = AlamofireSingleTon.sharedInstance
        debugPrint("param" , params)
        if fileURl == nil && imageData == nil {
            request.requestPost(serviceName: ServiceNameConstants.complainController, parameters: params) { (Data, Err) in
                if Data != nil {
                    self.hideProgress()
                    debugPrint(Data as Any)
                    do {
                        
                        let response = try JSONDecoder().decode(CommonResponse.self, from:Data!)
                        if response.status == "200" {
                            
                            self.toast(message: response.message, type: .Success)
                            DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                                self.navigationController?.popViewController(animated: true)
                            }
                           
                        }else {
                            self.view.makeToast(response.message,duration:2,position:.bottom,style:self.failureStyle)
                        }
                        debugPrint(Data as Any)
                    } catch {
                        debugPrint("parse error")
                    }
                }
            }
        }else if fileURl != nil &&  imageData != nil  {
            
            request.requestPostMultipartImageAndAudio(serviceName: ServiceNameConstants.complainController, parameters: params, fileURL:fileURl,compression: 0, imageFile: imgComplaint.image, fileParam: "complains_track_voice" ,imageFileParam: "complains_track_img") { (Data, Err) in
                if Data != nil {
                    self.hideProgress()
                    debugPrint(Data as Any)
                    do {
                        
                        let response = try JSONDecoder().decode(CommonResponse.self, from:Data!)
                        if response.status == "200" {
                            
                            self.toast(message: response.message, type: .Success)
                            DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                                self.navigationController?.popViewController(animated: true)
                            }
                         
                        }else {
                            self.view.makeToast(response.message,duration:2,position:.bottom,style:self.failureStyle)
                        }
                        debugPrint(Data as Any)
                    } catch {
                        debugPrint("parse error")
                    }
                }
            }
            
            
        }else if fileURl != nil{
            request.requestPostMultipartDocument(serviceName: ServiceNameConstants.complainController, parameters: params, fileURL:fileURl, fileParam: "complains_track_voice", compression: 0) { (Data, Err) in
                if Data != nil {
                    self.hideProgress()
                    debugPrint(Data as Any)
                    do {
                        
                        let response = try JSONDecoder().decode(CommonResponse.self, from:Data!)
                        if response.status == "200" {
                            self.toast(message: response.message, type: .Success)
                            DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                                self.navigationController?.popViewController(animated: true)
                            }
                        }else {
                            self.view.makeToast(response.message,duration:2,position:.bottom,style:self.failureStyle)
                        }
                        debugPrint(Data as Any)
                    } catch {
                        debugPrint("parse error")
                    }
                }
            }
        } else if imageData != nil  {
            request.requestPostMultipartImage(serviceName: ServiceNameConstants.complainController, parameters: params, imageFile: imageData, fileName: "complains_track_img", compression: 0.3) { (Data, Err) in
                if Data != nil {
                    self.hideProgress()
                    debugPrint(Data as Any)
                    do {
                        
                        let response = try JSONDecoder().decode(CommonResponse.self, from:Data!)
                        if response.status == "200" {
                            
                            self.toast(message: response.message, type: .Success)
                            DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                                self.navigationController?.popViewController(animated: true)
                            }
                        }else {
                            self.view.makeToast(response.message,duration:2,position:.bottom,style:self.failureStyle)
                        }
                        debugPrint(Data as Any)
                    } catch {
                        debugPrint("parse error")
                    }
                }
            }
        }
        
    }

    @IBAction func btnRemoveAudioRecording(_ sender: UIButton) {

        if isRecording == false{
            self.recordingTimeLabel.text = "00:00"
            self.lblAudioPathName.text = ""
            self.fileURl = nil
            self.viewRecordedAudio.isHidden = true
        }else{
            if recordingTimeLabel.text != "00:30"{
                showAlertMessage(title: "", msg: "Please stop audio recording to remove the file")
            }
        }

    }

}

extension EditComplainVC : UIImagePickerControllerDelegate,UINavigationControllerDelegate{
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]){
        picker.dismiss(animated: true, completion: nil)
        guard (info[.originalImage] as? UIImage) != nil else {
            debugPrint("Image not found!")
            return
        }
        
        if let img = info[.editedImage] as? UIImage
        {
            let fixOrientationImage = img.fixOrientation()
            imgComplaint.image = fixOrientationImage
            
            
        }else if let img = info[.originalImage] as? UIImage
        {
            //image = img
            let fixOrientationImage = img.fixOrientation()
            imgComplaint.image = fixOrientationImage
            
        }
        
        // imgComplaint.image = selectedImage
    }
}
extension EditComplainVC{
    func textFieldDidBeginEditing(_ textField: UITextField) {
        switch (textField) {
            //        case tfComplainTitle:
            //            tfViewComplainTitleHeightConstraint.constant = 2
        //            break;
        case tfCompainDesc:
            //tfViewComplainDescriptioHeightConstraint.constant = 2
            break;
        default:
            break;
        }
    }
    
    func textFieldDidEndEditing(_ textField: UITextField) {
        switch (textField) {
            //        case tfComplainTitle:
            //            tfViewComplainTitleHeightConstraint.constant = 1
        //            break;
        case tfCompainDesc:
            // tfViewComplainDescriptioHeightConstraint.constant = 1
            break;
            
        default:
            break;
        }
    }
}

extension EditComplainVC : UIPickerViewDelegate, UIPickerViewDataSource , UIScrollViewDelegate{
    
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        if pickerView.tag == 1{
            return 1
        }else{
            return 0
        }
    }
    
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        if pickerView.tag == 1{
            return complainCatList.count
        }else{
            return 0
        }
    }
    
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        if pickerView.tag == 1{
            return complainCatList[row].categoryName
        }else{
            return ""
        }
    }
    
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        if pickerView.tag == 1{
            selectedIndex = row
        }else{
            selectedIndex = 0
        }
    }
}
extension EditComplainVC : AVAudioRecorderDelegate, AVAudioPlayerDelegate{
    
    
    
    
}
extension Date {
    func generateCurrentTimeStamp () -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyyMMddhhmmss"
        return (formatter.string(from: Date()) as NSString) as String
    }
}
extension UIImage {

    func fixOrientation() -> UIImage {

        // No-op if the orientation is already correct
        if ( self.imageOrientation == UIImage.Orientation.up ) {
            return self;
        }

        // We need to calculate the proper transformation to make the image upright.
        // We do it in 2 steps: Rotate if Left/Right/Down, and then flip if Mirrored.
        var transform: CGAffineTransform = CGAffineTransform.identity

        if ( self.imageOrientation == UIImage.Orientation.down || self.imageOrientation == UIImage.Orientation.downMirrored ) {
            transform = transform.translatedBy(x: self.size.width, y: self.size.height)
            transform = transform.rotated(by: CGFloat(Double.pi))
        }

        if ( self.imageOrientation == UIImage.Orientation.left || self.imageOrientation == UIImage.Orientation.leftMirrored ) {
            transform = transform.translatedBy(x: self.size.width, y: 0)
            transform = transform.rotated(by: CGFloat(Double.pi / 2.0))
        }

        if ( self.imageOrientation == UIImage.Orientation.right || self.imageOrientation == UIImage.Orientation.rightMirrored ) {
            transform = transform.translatedBy(x: 0, y: self.size.height);
            transform = transform.rotated(by: CGFloat(-Double.pi / 2.0));
        }

        if ( self.imageOrientation == UIImage.Orientation.upMirrored || self.imageOrientation == UIImage.Orientation.downMirrored ) {
            transform = transform.translatedBy(x: self.size.width, y: 0)
            transform = transform.scaledBy(x: -1, y: 1)
        }

        if ( self.imageOrientation == UIImage.Orientation.leftMirrored || self.imageOrientation == UIImage.Orientation.rightMirrored ) {
            transform = transform.translatedBy(x: self.size.height, y: 0);
            transform = transform.scaledBy(x: -1, y: 1);
        }

        // Now we draw the underlying CGImage into a new context, applying the transform
        // calculated above.
        let ctx: CGContext = CGContext(data: nil, width: Int(self.size.width), height: Int(self.size.height),
                                       bitsPerComponent: self.cgImage!.bitsPerComponent, bytesPerRow: 0,
                                       space: self.cgImage!.colorSpace!,
                                       bitmapInfo: self.cgImage!.bitmapInfo.rawValue)!;

        ctx.concatenate(transform)

        if ( self.imageOrientation == UIImage.Orientation.left ||
            self.imageOrientation == UIImage.Orientation.leftMirrored ||
            self.imageOrientation == UIImage.Orientation.right ||
            self.imageOrientation == UIImage.Orientation.rightMirrored ) {
            ctx.draw(self.cgImage!, in: CGRect(x: 0,y: 0,width: self.size.height,height: self.size.width))
        } else {
            ctx.draw(self.cgImage!, in: CGRect(x: 0,y: 0,width: self.size.width,height: self.size.height))
        }

        // And now we just create a new UIImage from the drawing context and return it
        return UIImage(cgImage: ctx.makeImage()!)
    }


}
