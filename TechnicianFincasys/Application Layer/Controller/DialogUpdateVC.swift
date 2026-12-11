//
//  DialogUpdateVC.swift
//  Secretary App
//
//  Created by Silverwing Technologies on 04/08/21.
//  Copyright © 2021 silverwing. All rights reserved.
//

import UIKit

class DialogUpdateVC: UIViewController {

    @IBOutlet weak var lblVersionName: UILabel!
    @IBOutlet weak var vwDailog: UIView!
    var versionName = ""
    var context : SplashVC!
    override func viewDidLoad() {
        super.viewDidLoad()
        lblVersionName.text = ("Version \(versionName)")
    }
    
    @IBAction func onClickUpdate(_ sender: Any) {
        let urlStr = "https://apps.apple.com/in/app/service-provider-fincasys/id1568857351"
        
             if #available(iOS 10.0, *) {
                 UIApplication.shared.open(URL(string: urlStr)!, options: [:], completionHandler: nil)

             } else {
                 UIApplication.shared.openURL(URL(string: urlStr)!)
             }
        DispatchQueue.main.asyncAfter(deadline: .now() + 1){
            if UserDefaults.standard.object(forKey: StringConstants.KEY_LOGIN_DATA) != nil{
                Utils.setHomeRootLocation()
            }else{
                Utils.setLoginRootLocation()
            }
        }
    }
    
   

}
