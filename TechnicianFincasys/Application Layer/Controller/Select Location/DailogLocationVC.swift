//
//  DailogLocationVC.swift
//  Finca
//
//  Created by anjali on 11/07/19.
//  Copyright © 2019 anjali. All rights reserved.
//

import UIKit
import Speech
protocol PassStateIdDelegate {
   
    func PassStateId(StateId:String,stateName:String!,selectIndex:String!)
    func PassCityIdandName(CityId:String,CityName:String!,stateid:String!,selectIndex:String)
}
class DailogLocationVC: BaseVC {
    var StrStateId = ""
    var StrCityId = ""
    var Delegate : PassStateIdDelegate!
    var IscomefromMarketPlace = ""
    var IscomeFromClassified = ""
    var ArrFiltercountries = [CountryModel]()
    var ArrFilterstates = [StateModel]()
    var ArrFiltercity = [CityModel]()
    
    private var speechRecognizer = SFSpeechRecognizer(locale: Locale.init(identifier: "en-US"))
    private var recognitionRequest: SFSpeechAudioBufferRecognitionRequest?
    private var recognitionTask: SFSpeechRecognitionTask?
    private let audioEngine = AVAudioEngine()
    private var inputNode: AVAudioInputNode!
    var type:String!
    var state_id:String!
    var itemCell = "LocationCell"
    @IBOutlet weak var microphoneButton: UIButton!
    @IBOutlet weak var VwBlink:UIView!
    @IBOutlet weak var tfSearch: UITextField!
    @IBOutlet weak var tbvData: UITableView!
    
    @IBOutlet weak var bDone: UIButton!
    @IBOutlet weak var bCancel: UIButton!
    var selectedIndex : String!
    var countries = [CountryModel]()
    var filterCountries = [CountryModel]()
    var selectLocationVC:SelectLocationVC!
    //var allclassifiedVC:AllClassifiedVC!
   // var classiLocationFilter : ClassifiedLocationFilterVC!
    var states = [StateModel]()
    var filterStates = [StateModel]()
    var cities = [CityModel]()
    var filterCities = [CityModel]()
    var selectedRow : Int!
    var selectData = ""
    var fullStr = ""
    var IsRecord = false
    //var selectDialogVC : DialogSelectLocationMarketPlace!
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view.
        
        //countries = UserDefaults.standard.value(forKey: "Countries") as! [CountryModel]
        let inb = UINib(nibName: itemCell, bundle: nil)
        tbvData.register(inb, forCellReuseIdentifier: itemCell)
        
        tbvData.delegate = self
        tbvData.dataSource = self
        tbvData.separatorStyle = .none
        if type == "state" {
            filterStates = states
            if doGetValueLanguage(forKey: "search_state") != "" {
                tfSearch.placeholder = doGetValueLanguage(forKey: "search_state")
            }
            
        } else if type == "country"  {
            filterCountries = countries
            if doGetValueLanguage(forKey: "search_country") != "" {
                tfSearch.placeholder = doGetValueLanguage(forKey: "search_country")
            }
           
        } else if type == "city" {
            filterCities = cities
            if doGetValueLanguage(forKey: "search_city") != "" {
              tfSearch.placeholder = doGetValueLanguage(forKey: "search_city")
            }
         
            //doFilerCity()
        }
        
       
        // hideKeyBoardHideOutSideTouch()
        tfSearch.addTarget(self, action: #selector(textFieldDidChange(textField:)), for: UIControl.Event.editingChanged)
        tfSearch.delegate = self
        VwBlink.isHidden = true
       // self.setupSpeech()
        if doGetValueLanguage(forKey: "cancel") != "" {
             bDone.setTitle(doGetValueLanguage(forKey: "done"), for: .normal)
             bCancel.setTitle(doGetValueLanguage(forKey: "cancel"), for: .normal)
          
        }
    }
    @IBAction func onClickClear(_ sender: Any) {
     
        selectedRow = nil
        
        switch AVAudioSession.sharedInstance().recordPermission {
        case AVAudioSession.RecordPermission.granted:
            debugPrint("Permission granted")
        case AVAudioSession.RecordPermission.denied:
            debugPrint("Pemission denied")
            showAlertMsg(title: "", msg: "Fincasys needs access to microphone.Tap Settings -> turn on Microphone")
            return
        case AVAudioSession.RecordPermission.undetermined:
            debugPrint("Request permission here")
            AVAudioSession.sharedInstance().requestRecordPermission({ (granted) in
                // Handle granted
            })
        @unknown default: break
            
        }
        
        if audioEngine.isRunning {
               audioEngine.stop()
                recognitionRequest?.endAudio()
                microphoneButton.isEnabled = false
              
           } else {
              //  microphoneButton.isEnabled = true
               // startRecording()
            
           }
    }
    func showAlertMsg(title:String, msg:String) {
        let alert = UIAlertController(title: title, message: msg, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "Settings", style: .default, handler: { action in
            
            alert.dismiss(animated: true, completion: nil)
            UIApplication.shared.open(URL(string: UIApplication.openSettingsURLString)!)
        }))
        
        
        alert.addAction(UIAlertAction(title: "Cancel", style: .default, handler: { action in
            alert.dismiss(animated: true, completion: nil)
        }))
        self.present(alert, animated: true)
    }
//    func startRecording() {
//
//        VwBlink.isHidden = false
//        VwBlink.backgroundColor = ColorConstant.primaryColor
//        VwBlink.startBlink()
//
//        if recognitionTask != nil {
//            recognitionTask?.cancel()
//            recognitionTask = nil
//        }
//
//        let audioSession = AVAudioSession.sharedInstance()
//        do {
//            //try audioSession.setCategory(AVAudioSession.Category.record)
//            try audioSession.setCategory(.playAndRecord, mode: .measurement, options: .defaultToSpeaker)
//            try audioSession.setMode(AVAudioSession.Mode.measurement)
//            try audioSession.setActive(true, options: .notifyOthersOnDeactivation)
//        } catch {
//            debugPrint("audioSession properties weren't set because of an error.")
//        }
//
//        recognitionRequest = SFSpeechAudioBufferRecognitionRequest()
//
//        inputNode = audioEngine.inputNode
//        audioEngine.inputNode.removeTap(onBus: 0)
//
//        guard let recognitionRequest = recognitionRequest else {
//            fatalError("Unable to create an SFSpeechAudioBufferRecognitionRequest object")
//        }
//        recognitionRequest.shouldReportPartialResults = true
//
//        DispatchQueue.main.async { [unowned self] in
//
//            recognitionTask = speechRecognizer?.recognitionTask(with: recognitionRequest, resultHandler: { (result, error) in
//
//                var isFinal = false
//
//                if result != nil {
//
//                    isFinal = (result?.isFinal)!
//                    debugPrint(result?.bestTranscription.formattedString ?? "")
//                    let Str = result?.bestTranscription.formattedString ?? ""
//                    fullStr = Str.trimmingCharacters(in: .whitespaces)
//                    tfSearch.text = fullStr
//                    selectedIndex = nil
//                    if type == "country" {
//
//                        filterCountries = []
//                        filterCountries = fullStr.isEmpty ? countries : countries.filter({ (item:CountryModel) -> Bool in
//
//                                              return item.name.lowercased().range(of: fullStr, options: .caseInsensitive, range: nil, locale: nil) != nil
//                                          })
//
//                    } else if type == "state"  {
//
//                                        filterStates = []
//
//                                        filterStates = fullStr.isEmpty ? states : states.filter({ (item:StateModel) -> Bool in
//
//                                              return item.name.lowercased().range(of: fullStr, options: .caseInsensitive, range: nil, locale: nil) != nil
//                                          })
//
//                    } else if type == "city" {
//                                        filterCities = []
//                                          filterCities = fullStr.isEmpty ? cities : cities.filter({ (item:CityModel) -> Bool in
//
//                                              return item.name.lowercased().range(of: fullStr, options: .caseInsensitive, range: nil, locale: nil) != nil
//                                          })
//                                      }
//
//                    tbvData.reloadData()
//                }
//                if error != nil || isFinal {
//
//                   // self.audioEngine.stop()
//                    inputNode.removeTap(onBus: 0)
//                    //self.recognitionRequest = nil
//                    self.recognitionTask = nil
//                    self.microphoneButton.isEnabled = true
//                    recognitionRequest.endAudio()
//
//                 //   imgClose.image = UIImage.init(named: "mic_off")
//                    VwBlink.isHidden = true
//                    VwBlink.stopBlink()
//                    self.microphoneButton.isEnabled = true
//
//                }else
//                {
//
//                    self.audioEngine.stop()
//                    inputNode.removeTap(onBus: 0)
//                    self.recognitionRequest = nil
//                    self.recognitionTask = nil
//                    self.microphoneButton.isEnabled = false
//                    recognitionRequest.endAudio()
//                    VwBlink.isHidden = false
//
//                }
//            })
//
//            }
//        let recordingFormat = inputNode.outputFormat(forBus: 0)
//        inputNode.installTap(onBus: 0, bufferSize: 1024, format: recordingFormat) { (buffer, when) in
//            self.recognitionRequest?.append(buffer)
//
//        }
//        audioEngine.prepare()
//        do {
//            try audioEngine.start()
//        } catch {
//            debugPrint("audioEngine couldn't start because of an error.")
//        }
//
//      //  textView.text = "Say something, I'm listening!"
//
//    }
//    @IBAction func microphoneTapped(_ sender: AnyObject) {
//        if audioEngine.isRunning {
//               audioEngine.stop()
//               recognitionRequest?.endAudio()
//               microphoneButton.isEnabled = false
//               microphoneButton.setTitle("Start Recording", for: .normal)
//           } else {
//               startRecording()
//               microphoneButton.setTitle("Stop Recording", for: .normal)
//           }
//    }
    
    func setupSpeech() {

           self.microphoneButton.isEnabled = false
           self.speechRecognizer?.delegate = self

           SFSpeechRecognizer.requestAuthorization { (authStatus) in

               var isButtonEnabled = false

               switch authStatus {
               case .authorized:
                   isButtonEnabled = true

               case .denied:
                   isButtonEnabled = false
                   debugPrint("User denied access to speech recognition")

               case .restricted:
                   isButtonEnabled = false
                   debugPrint("Speech recognition restricted on this device")

               case .notDetermined:
                   isButtonEnabled = false
                   debugPrint("Speech recognition not yet authorized")
               }

               OperationQueue.main.addOperation() {
                   self.microphoneButton.isEnabled = isButtonEnabled
               }
           }
       }

    func doInitSpeechRecogniser(){
                VwBlink.isHidden = true
//                imgClose.image = UIImage.init(named: "mic_off")
                microphoneButton.isEnabled = false
                speechRecognizer?.delegate = self
                SFSpeechRecognizer.requestAuthorization { (authStatus) in
                    var isButtonEnabled = false
        
                    switch authStatus {
                    case .authorized:
                        isButtonEnabled = true
        
                    case .denied:
                        isButtonEnabled = false
                        debugPrint("User denied access to speech recognition")
        
                    case .restricted:
                        isButtonEnabled = false
                        debugPrint("Speech recognition restricted on this device")
        
                    case .notDetermined:
                        isButtonEnabled = false
                        debugPrint("Speech recognition not yet authorized")
                    }
        
                    OperationQueue.main.addOperation() {
                        self.microphoneButton.isEnabled = isButtonEnabled
                    }
                }
    }
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        return view.endEditing(true)
    }
    @objc func textFieldDidChange(textField: UITextField) {
        
        //your code
        if type == "state" {
            
            filterStates = textField.text!.isEmpty ? states : states.filter({ (item:StateModel) -> Bool in
                
                return item.name.range(of: textField.text!, options: .caseInsensitive, range: nil, locale: nil) != nil
            })
            
            tbvData.reloadData()
        } else if type == "country" {
            filterCountries = textField.text!.isEmpty ? countries : countries.filter({ (item:CountryModel) -> Bool in
                
                return item.name.range(of: textField.text!, options: .caseInsensitive, range: nil, locale: nil) != nil
            })
            
            tbvData.reloadData()
        }else if type == "city" {
            filterCities = textField.text!.isEmpty ? cities : cities.filter({ (item:CityModel) -> Bool in
                
                return item.name.range(of: textField.text!, options: .caseInsensitive, range: nil, locale: nil) != nil
            })
            
            tbvData.reloadData()
        }
        
    }
    @IBAction func onClickDone(_ sender: Any) {
        
        if IscomefromMarketPlace == "1"
        {
            
            if selectedRow != nil
            {
                
            if type == "state"
            {
                let StateId = filterStates[selectedRow].stateID
                let StateName = filterStates[selectedRow].name
                UserDefaults.standard.setValue(StateName, forKey: "STATENAME")
                UserDefaults.standard.setValue(StateId, forKey: "STATEID")
                UserDefaults.standard.synchronize()
                Delegate.PassStateId(StateId: StateId ?? "", stateName: StateName ?? "", selectIndex: selectedIndex ?? "")
            }else if type == "city" {
             
                let CityID = filterCities[selectedRow].cityID
                let Cityname = filterCities[selectedRow].name
                let Stateid = filterCities[selectedRow].stateID
                UserDefaults.standard.setValue(Cityname, forKey: "CITYNAME")
                UserDefaults.standard.setValue(CityID, forKey: "CITYID")
                UserDefaults.standard.synchronize()
                Delegate.PassCityIdandName(CityId: CityID ?? "", CityName: Cityname ?? "", stateid: Stateid, selectIndex: selectedIndex ?? "")
            }
            }
            
        }
        
        if selectLocationVC == nil
        {
            self.dismiss(animated: true, completion: nil)
            return
        }
        if selectedRow != nil{
         
            if type == "state" {
                
                selectLocationVC.state_id = filterStates[selectedRow].stateID
                selectLocationVC.state = filterStates[selectedRow].name
                
            } else if type == "country" {
                //                     selectedIndex = filterCountries[selectedRow].name
                
                
                selectLocationVC.country_code = "+\(filterCountries[selectedRow].country_code ?? "")"
                selectLocationVC.country_id = filterCountries[selectedRow].countryID
                selectLocationVC.country = filterCountries[selectedRow].name
            }else if type == "city" {
                //                    selectedIndex = filterCities[selectedRow].name
                selectLocationVC.city_id = filterCities[selectedRow].cityID
                selectLocationVC.city = filterCities[selectedRow].name
            }
            selectLocationVC.reloadArrays()
        }
        self.dismiss(animated: true, completion: nil)
    }
    @IBAction func onClickCancel(_ sender: Any) {
        self.dismiss(animated: true, completion: nil)
    }
}

extension DailogLocationVC : UITableViewDelegate,UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        
        if type == "state" {
            return  self.filterStates.count
        } else if type == "country"  {
            return self.filterCountries.count
        } else if type == "city" {
            return self.filterCities.count
        }
        return 10
    }
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        
        let cell = tableView.dequeueReusableCell(withIdentifier: self.itemCell, for: indexPath) as! LocationCell
        cell.selectionStyle = .none
        
        
        if type == "state" {
            if selectedIndex == filterStates[indexPath.row].name {
                cell.ivImage.image = UIImage(named: "radio-select")
            } else {
                cell.ivImage.image = UIImage(named: "radio_unchecked")
            }
            cell.lbTitle.text = filterStates[indexPath.row].name
            
        } else  if type == "country" {
            if selectedIndex == filterCountries[indexPath.row].name {
                cell.ivImage.image = UIImage(named: "radio-select")
            } else {
                cell.ivImage.image = UIImage(named: "radio_unchecked")
            }
            cell.lbTitle.text = filterCountries[indexPath.row].name
            
        }else  if type == "city" {
            if selectedIndex == filterCities[indexPath.row].name {
                cell.ivImage.image = UIImage(named: "radio-select")
            } else {
                cell.ivImage.image = UIImage(named: "radio_unchecked")
            }
            cell.lbTitle.text = filterCities[indexPath.row].name
            
        }
        cell.ivImage.imageTintColor = #colorLiteral(red: 0.4078431373, green: 0.1803921569, blue: 0.4901960784, alpha: 1)
        cell.ivImage.image = cell.ivImage.image?.withRenderingMode(.alwaysTemplate)
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 40.0
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        self.selectedRow = indexPath.row
        if type == "state" {
            selectedIndex = filterStates[indexPath.row].name
            
            //            selectLocationVC.state_id = filterStates[indexPath.row].stateID
            //            selectLocationVC.state = filterStates[indexPath.row].name
            //             //selectItemState(index: indexPath.row, isFirstTime: false)
            //
        } else if type == "country" {
            selectedIndex = filterCountries[indexPath.row].name
            //             selectLocationVC.country_id = filterCountries[indexPath.row].countryID
            //              selectLocationVC.country = filterCountries[indexPath.row].name
        }else if type == "city" {
            selectedIndex = filterCities[indexPath.row].name
            //             selectLocationVC.city_id = filterCities[indexPath.row].cityID
            //            selectLocationVC.city = filterCities[indexPath.row].name
        }
        self.view.endEditing(true)
        tableView.reloadData()
        
    }
}
extension DailogLocationVC: SFSpeechRecognizerDelegate {
func speechRecognizer(_ speechRecognizer: SFSpeechRecognizer, availabilityDidChange available: Bool) {
        if available {
            self.microphoneButton.isEnabled = true
        } else {
            self.microphoneButton.isEnabled = false
        }
    }
}




