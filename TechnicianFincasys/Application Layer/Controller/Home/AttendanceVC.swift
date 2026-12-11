//
//  AttendanceVC.swift
//  TechnicianFincasys
//
//  Created by CHPL 2 on 15/07/22.
//

import UIKit
import FSCalendar

class AttendanceVC: BaseVC {

        @IBOutlet weak var lblActivity : UILabel!
        @IBOutlet weak var lblmonth1 : UILabel!
        @IBOutlet weak var lblmonth2 : UILabel!
        @IBOutlet weak var lblmonth3 : UILabel!
        @IBOutlet weak var lblmonth4 : UILabel!
        @IBOutlet weak var lblUnit1 : UILabel!
        @IBOutlet weak var lblUnit2 : UILabel!
        @IBOutlet weak var lblUnit3 : UILabel!
        @IBOutlet weak var lblUnit4 : UILabel!
        @IBOutlet weak var lblBillAmt1 : UILabel!
        @IBOutlet weak var lblBillAmt2 : UILabel!
        @IBOutlet weak var lblBillAmt3 : UILabel!
        @IBOutlet weak var lblBillAmt4 : UILabel!
        @IBOutlet weak var lblStatus1 : UILabel!
        @IBOutlet weak var lblStatus2 : UILabel!
        @IBOutlet weak var lblStatus3 : UILabel!
        @IBOutlet weak var lblStatus4 : UILabel!
        @IBOutlet weak var HeightTblvw: NSLayoutConstraint!
        @IBOutlet weak var tblvw : UITableView!
        @IBOutlet weak var lblDate: UILabel!
        @IBOutlet weak var calendarView: FSCalendar!
        @IBOutlet weak var lblAttendance: UILabel!
        @IBOutlet weak var lblEnteredTime: UILabel!
        @IBOutlet weak var lblLeftTime: UILabel!
        @IBOutlet weak var viewPresent: UIView!
        @IBOutlet weak var stackViewEnteredExit: UIStackView!
        @IBOutlet weak var viewNodataAvailable: UIView!
        @IBOutlet weak var lblScreenTitle: UILabel!
        @IBOutlet weak var lblPresent: UILabel!
        @IBOutlet weak var lblAbsent: UILabel!
        @IBOutlet weak var lblLastAttendance: UILabel!
        @IBOutlet weak var lblMonthTitle: UILabel!
        @IBOutlet weak var lblUnitTitle: UILabel!
        @IBOutlet weak var lblBillAmountTitle: UILabel!
        @IBOutlet weak var lblStatus: UILabel!
        @IBOutlet weak var lblpresent:UILabel!
        @IBOutlet weak var lblabsent:UILabel!
        @IBOutlet weak var lbllastSummary:UILabel!
        @IBOutlet weak var stack1: UIStackView!
        @IBOutlet weak var stack2: UIStackView!
        @IBOutlet weak var stack3: UIStackView!
        @IBOutlet weak var stack4: UIStackView!
        @IBOutlet weak var stack5: UIStackView!
        var ArrPresent = NSMutableArray()
        var ArrAbsent = NSMutableArray()
        var InoutTime = [InOutTime]()
        var attendanceList = [EmpAttend]()
        var summaryList = [Summary]()
        var Arrmonth = NSMutableArray()
        var ArrUnit = NSMutableArray()
        var ArrBillamt = NSMutableArray()
        var ArrStatus = NSMutableArray()
        var lblWorkingDays : String!
        var StrPresent = ""
        var StrAbsent = ""
        var isComeFrom = ""
        var bookingId = ""
        var facilityId = ""
        var ArrPresents = NSMutableArray()
        var ArrAbsents = NSMutableArray()
        var Currentmonth = String()
        var Currentmonth2 = String()
        var current = String()
        var Visitorid = ""
    
        fileprivate lazy var dateFormatter: DateFormatter = {
            let formatter = DateFormatter()
            formatter.dateFormat = "yyyy-MM-dd"
            return formatter
        }()
        
        override func viewDidLoad() {
            super.viewDidLoad()
            doGetMyEmployes()
            HeightTblvw.constant = 0
            calendarView.delegate = self
            calendarView.dataSource = self
            tblvw.isHidden = true
            lblActivity.isHidden = false
            let formatter = DateFormatter()
            formatter.dateFormat = "MM"
            Currentmonth = formatter.string(from: Date())
            lblMonthTitle.text = "Month"
            lblUnitTitle.text = "Present Days"
            lblBillAmountTitle.text = "Absent Days"
            lblStatus.text = "Total Days"
            lblLastAttendance.text = "Previous Attendance Record"
            lblActivity.text = "Select date to view in out activity"
            lblScreenTitle.text = "Present Days"
            
        }
       
        
        @IBAction func onClickBack(_ sender: Any) {
            self.navigationController?.popViewController(animated: true)
        }
    func doGetMyEmployes() {
    
        let params = ["key":ServiceNameConstants.API_KEY,
                      "getEmpAttendNew":"getEmpAttendNew",
                      "society_id":doGetLocalDataUser().society_id!,
                      "unit_id":"",
                      "emp_id":doGetLocalDataUser().emp_id!,
                      "language_id":"1"]
        debugPrint("param" , params)
        let requrest = AlamofireSingleTon.sharedInstance

        requrest.requestPost(serviceName: ServiceNameConstants.employeeListController, parameters: params) { (json, error) in
            
            if json != nil {

                debugPrint(json as Any)
                do {
                    let response = try JSONDecoder().decode(ResponseEmployeeList.self, from:json!)
                    if response.status == "200" {
                        
                        self.attendanceList.append(contentsOf: response.empAttend)
                        self.summaryList.append(contentsOf: response.summary)
                        
                        let PresentStr = self.summaryList[3].total_working_days ?? ""
                        self.lblpresent.text = self.doGetValueLanguage(forKey: "present") + "(" + PresentStr + ")"
                        
                        let AbsentStr = self.summaryList[3].absunt_days ?? ""
                           
                        self.lblabsent.text = self.doGetValueLanguage(forKey: "absent")  + "(" + AbsentStr + ")"
                          
                        
                        for items in self.summaryList
                        {
                            self.Arrmonth.add(items.month_name ?? "")
                            self.ArrUnit.add(items.total_working_days ?? "")
                            self.ArrBillamt.add(items.absunt_days ?? "")
                            self.ArrStatus.add(items.totalDaysMonth ?? "")
                        }
                        self.lblmonth1.text = self.Arrmonth[0] as? String
                        self.lblmonth2.text = self.Arrmonth[1] as? String
                        self.lblmonth3.text = self.Arrmonth[2] as? String
                        self.lblmonth4.text = self.Arrmonth[3] as? String
                        
                        self.lblUnit1.text = self.ArrUnit[0] as? String
                        self.lblUnit2.text = self.ArrUnit[1] as? String
                        self.lblUnit3.text = self.ArrUnit[2] as? String
                        self.lblUnit4.text = self.ArrUnit[3] as? String
                        self.lblBillAmt1.text = self.ArrBillamt[0] as? String
                        self.lblBillAmt2.text = self.ArrBillamt[1] as? String
                        self.lblBillAmt3.text = self.ArrBillamt[2] as? String
                        self.lblBillAmt4.text = self.ArrBillamt[3] as? String
                        self.lblStatus1.text = self.ArrStatus[0] as? String
                        self.lblStatus2.text = self.ArrStatus[1] as? String
                        self.lblStatus3.text = self.ArrStatus[2] as? String
                        self.lblStatus4.text = self.ArrStatus[3] as? String
                        
                        self.StrPresent = self.summaryList[0].total_working_days
                        self.StrAbsent = self.summaryList[0].absunt_days
                     
                        for item in self.attendanceList{
                            let dateString = self.dateFormatter.string(from: Date() )
                            if item.att_date == dateString{
                                if item.isPresent == true {
                                  
                                    break
                                }
                            }
                        }
                        self.calendarView.reloadData()
                        debugPrint("Data get successfully")
                    }
                } catch {
                    debugPrint("parse error")
                }
            }
        }
    }
    }


    extension AttendanceVC : FSCalendarDataSource, FSCalendarDelegate, FSCalendarDelegateAppearance {
        
        func minimumDate(for calendar: FSCalendar) -> Date {

            return Calendar.current.date(byAdding: .month, value: -3, to: Date())!
            
        }
        func maximumDate(for calendar: FSCalendar) -> Date {
            return Date()
               
        }
        func calendarCurrentPageDidChange(_ calendar: FSCalendar) {
            debugPrint("Changed")
            let currentPageDate = calendar.currentPage
            let month = Calendar.current.component(.month, from: currentPageDate)
           
            let inputFormatter = DateFormatter()
            inputFormatter.dateFormat = "MM"
            let showDate = inputFormatter.date(from: String(month))
            inputFormatter.dateFormat = "MM"
            let resultStrings = inputFormatter.string(from: showDate!)
            debugPrint(resultStrings)
            
            for items in self.summaryList
            {
                let name = items.month_name
                let fullNameArr = name!.components(separatedBy: "-")
                let firstName = fullNameArr[0] //First
                //let lastName = fullNameArr[1]
                
                let inputFormatter = DateFormatter()
                inputFormatter.dateFormat = "MM"
                let showDate = inputFormatter.date(from: firstName)
                inputFormatter.dateFormat = "MM"
                let resultString = inputFormatter.string(from: showDate!)
                if resultStrings == resultString
                {
                   
                    self.lblpresent.text = "Present" + "(" + items.total_working_days + ")"
                    self.lblabsent.text = "Absent" + "(" + items.absunt_days + ")"
                }
             
            }
          
        }
        func calendar(_ calendar: FSCalendar, didSelect date: Date, at monthPosition: FSCalendarMonthPosition) {
            
            let myString = (String(describing: date))
            let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "yyyy-MM-dd HH:mm:ss z"
            let date = dateFormatter.date(from: myString)
            dateFormatter.dateFormat = "yyyy-MM-dd"
           let dates =  dateFormatter.string(from: date!)
            debugPrint(monthPosition)
            
            for eventDate in attendanceList{
               
                if eventDate.att_date == dates{
                    
                    InoutTime = eventDate.in_out_time
                    HeightTblvw.constant = CGFloat(64 * InoutTime.count)
                    tblvw.isHidden = false
                    if InoutTime.count > 0
                    {
                        lblActivity.isHidden = true
                        tblvw.reloadData()
                    }else
                    {
                        lblActivity.isHidden = false
                        lblActivity.text = "No Data Available!"
                    }
                
                }
            }
        }
        func calendar(_ calendar: FSCalendar, appearance: FSCalendarAppearance, fillDefaultColorFor date: Date) -> UIColor? {
            let dateString = self.dateFormatter.string(from: date)
            
                    ArrPresents.removeAllObjects()
                    ArrAbsents.removeAllObjects()
            
            for eventDate in attendanceList{
                if eventDate.att_date == dateString{
                    if eventDate.isPresent {
                       
                        return ColorConstant.green500
                  
                    } else {
                        
                        return ColorConstant.red500
                    }
                }
            }
            return UIColor.white
        }
        func calendar(_ calendar: FSCalendar, appearance: FSCalendarAppearance, fillSelectionColorFor date: Date) -> UIColor? {
            
            let dateString = self.dateFormatter.string(from: date)
            
            for eventDate in attendanceList{
                if eventDate.att_date == dateString{
                    if eventDate.isPresent {
                       
                        return ColorConstant.green500

                    } else  {
                       
                        return ColorConstant.red500
                    }
                }
            }
           return UIColor()
        }
        func calendar(_ calendar: FSCalendar, appearance: FSCalendarAppearance, eventSelectionColorsFor date: Date) -> [UIColor]? {
            let dateString = self.dateFormatter.string(from: date)
            
            for eventDate in attendanceList{
                if eventDate.att_date == dateString{
                    
                    if eventDate.isPresent == true {
                        return [UIColor .clear]
                        
                    } else if eventDate.isPresent == false {
                        
                        return [UIColor .clear]
                    }
                }
            }
            return [UIColor.white]
        }
        func calendar(_ calendar: FSCalendar, numberOfEventsFor date: Date) -> Int {
          
            let dateString = self.dateFormatter.string(from: date)
            
            for eventDate in attendanceList{
                if eventDate.att_date == dateString{
                    return 1
                }
            }
            return 0
        }
    }
    extension AttendanceVC : UITableViewDelegate,UITableViewDataSource
    {
        func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
            
            return InoutTime.count
        }
        func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
            
            let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath) as! CellTime
            cell.lblintime.text =  "In Time" + " " + InoutTime[indexPath.row].int_time
            cell.lblOuttime.text = "Out Time" + " " +  InoutTime[indexPath.row].out_time
            cell.lblintime.textColor = ColorConstant.green500
            cell.lblOuttime.textColor = ColorConstant.red500
            cell.imgIn.setImageWithTint(ImageName: "outgoing", TintColor: ColorConstant.green500)
            cell.imgOut.setImageWithTint(ImageName: "incoming", TintColor: ColorConstant.red500)
            return cell
        }
        func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
            
            return 64
        }
    }
    class CellTime: UITableViewCell {
        
        @IBOutlet weak var lblintime:UILabel!
        @IBOutlet weak var lblOuttime:UILabel!
        @IBOutlet weak var imgIn: UIImageView!
        @IBOutlet weak var imgOut:UIImageView!
    }

extension UIImageView{
    func setImageWithTint(ImageName : String,TintColor:UIColor!){
        self.image = UIImage(named: ImageName)
        self.tintColor = TintColor
        self.image = self.image?.withRenderingMode(.alwaysTemplate)
    }
}
