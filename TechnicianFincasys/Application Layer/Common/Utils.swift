//
//  Utils.swift
//  Finca
//
//  Created by anjali on 01/06/19.
//  Copyright © 2019 anjali. All rights reserved.
//

import Foundation
import UIKit
import Kingfisher
import Alamofire
import CommonCrypto
import CryptoSwift
class Utils: NSObject {

  static  func aesEncrypt(key: String, iv: String, message: String) throws -> String{
        let data = message.data(using: .utf8)!
        // let enc = try AES(key: key, iv: iv, padding: .pkcs5).encrypt([UInt8](data))
        let enc = try AES(key: Array(key.utf8), blockMode: CBC(iv: Array(iv.utf8)), padding: .pkcs5).encrypt([UInt8](data))
        let encryptedData = Data(enc)
        return encryptedData.base64EncodedString()
    }

   static func aesDecrypt(key: String, iv: String, message: String) throws -> String {
        let data = NSData(base64Encoded: message, options: NSData.Base64DecodingOptions(rawValue: 0))
        let dec = try AES(key: key, iv: iv, padding: .pkcs5).decrypt([UInt8](data!))
        let decryptedData = Data(dec)
        return String(data: decryptedData, encoding: .utf8) ?? "Could not decrypt"
    }

    static func activeWindow() -> UIWindow? {
        let scenes = UIApplication.shared.connectedScenes.compactMap { $0 as? UIWindowScene }
        if let keyWindow = scenes.flatMap({ $0.windows }).first(where: { $0.isKeyWindow }) {
            return keyWindow
        }
        if let firstWindow = scenes.flatMap({ $0.windows }).first {
            return firstWindow
        }
        if let sceneDelegate = scenes.first?.delegate as? SceneDelegate, let window = sceneDelegate.window {
            return window
        }
        return (UIApplication.shared.delegate as? AppDelegate)?.window
    }

    static func setRootViewController(_ viewController: UIViewController) {
        let nav = UINavigationController()
        nav.viewControllers = [viewController]
        nav.isNavigationBarHidden = true

        if let appDelegate = UIApplication.shared.delegate as? AppDelegate {
            appDelegate.viewC = viewController
        }

        if let window = activeWindow() {
            window.rootViewController = nav
            window.makeKeyAndVisible()
        }
    }
    
    static func setsplashRootLocation() {

           let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle: nil)
           let gotoDashboardVC = storyBoard.instantiateViewController(withIdentifier: "idSplashVC") as! SplashVC
           setRootViewController(gotoDashboardVC)
           
       }
    
    static func setLoginRootLocation() {

           let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle: nil)
           let gotoDashboardVC = storyBoard.instantiateViewController(withIdentifier: "idSplashVC") as! SplashVC
           setRootViewController(gotoDashboardVC)
           
       }
    static func setHomeRootLocation() {
         let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle: nil)
    let gotoDashboardVC = storyBoard.instantiateViewController(withIdentifier: "idHomeVC") as! HomeVC
    setRootViewController(gotoDashboardVC)
        
    }

    static func setRoundImageWithBorder(imageView:UIImageView , color:UIColor){
        imageView.layer.cornerRadius = imageView.frame.width / 2
        imageView.clipsToBounds = true
        imageView.layer.borderColor = color.cgColor
        imageView.layer.borderWidth = 2
    }
   static func hexStringToUIColor (hex:String) -> UIColor {
        var cString:String = hex.trimmingCharacters(in: .whitespacesAndNewlines).uppercased()

        if (cString.hasPrefix("#")) {
            cString.remove(at: cString.startIndex)
        }

        if ((cString.count) != 6) {
            return UIColor.gray
        }

        var rgbValue:UInt32 = 0
        Scanner(string: cString).scanHexInt32(&rgbValue)

        return UIColor(
            red: CGFloat((rgbValue & 0xFF0000) >> 16) / 255.0,
            green: CGFloat((rgbValue & 0x00FF00) >> 8) / 255.0,
            blue: CGFloat(rgbValue & 0x0000FF) / 255.0,
            alpha: CGFloat(1.0)
        )
    }
    static func setImageFromUrl(imageView: UIImageView, urlString: String) {
        let urlEncoded = urlString.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed)
        
        guard let urlString = urlEncoded, let url = URL(string: urlString) else {
            imageView.image = UIImage(named: "placeholder")
            return
        }

        DispatchQueue.main.async {
            imageView.kf.setImage(
                with: url,
                placeholder: UIImage(named: "placeholder"),
                options: []
            ) { result in
                switch result {
                case .success(_):
                    break
                case .failure:
                    break
                }
            }
        }
    }

    static func setImageFromUrl(imageView: UIImageView, urlString: String, palceHolder: String) {
        let encodedUrlString = urlString.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed)
        
        guard let encodedUrlString = encodedUrlString, let url = URL(string: encodedUrlString) else {
            DispatchQueue.main.async {
                imageView.image = UIImage(named: palceHolder)
            }
            return
        }
        
        let processor = DownsamplingImageProcessor(size: imageView.bounds.size)
        
        DispatchQueue.main.async {
            imageView.kf.setImage(
                with: url,
                placeholder: UIImage(named: palceHolder),
                options: [
                    .processor(processor),
                    .scaleFactor(UITraitCollection.current.displayScale),
                    .transition(.fade(1)),
                    .cacheOriginalImage
                ],
                completionHandler: { result in
                    switch result {
                    case .success(_):
                        debugPrint("Task done")
                    case .failure(_):
                        debugPrint("Job failed")
                    }
                }
            )
        }
    }

    
    static func setRoundImage(imageView:UIImageView ){
        imageView.layer.cornerRadius = imageView.frame.width / 2
        imageView.clipsToBounds = true
        
    }
  
    static func updateLocalUserData(){
        //Utils.doCallMultiUnitApi()
    }

    static func userId() -> String {
        if UserDefaults.standard.data(forKey: StringConstants.KEY_LOGIN_DATA) != nil {
            return BaseVC().doGetLocalDataUser().emp_id ?? ""
        }
        return ""
    }
    static func convertToDictionary(text: String) -> [String: Any]? {
        if let data = text.data(using: .utf8) {
            do {
                return try JSONSerialization.jsonObject(with: data, options: []) as? [String: Any]
            } catch {
                debugPrint(error.localizedDescription)
            }
        }
        return nil
    }

}
