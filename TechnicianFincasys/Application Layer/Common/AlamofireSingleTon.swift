
import Foundation
import Alamofire
import SwiftyJSON
import CommonCrypto

class AlamofireSingleTon: NSObject {
    
    let mainUrl = "https://serenity.mysmartsociety.app/master/mainApi/"
//    let mainUrl = "https://silvertree.mysmartsociety.app/master/mainApi/"

//   let commonURL = "https://silvertree.mysmartsociety.app/master/commonApi/"
    let commonURL = "https://serenity.mysmartsociety.app/master/commonApi/"

    
    let thirdpartyURL = "https://offerscouponsdeals.in/api/merchant/"
    
    var dataDefine = Data()
//    https://offerscouponsdeals.in/api/merchant/stores_list
    static let sharedInstance = AlamofireSingleTon()
    let basevc = BaseVC()
    
    // Post request with *default Base URL*
    
    func requestPost(serviceName:String,parameters: [String:String]?,baseUer:String! = BaseVC().baseUrl() , completionHandler: @escaping (Data?, NSError?) -> ()) {
        
        let header : HTTPHeaders = basevc.getHeaders()
        var param = parameters
        param?.updateValue(basevc.doGetLanguageId() , forKey: "language_id")
       

        let url = "\(baseUer ?? "")\(serviceName)"
        debugPrint("url \(url)")
         AF.request(url, method: .post, parameters: param, encoder: URLEncodedFormParameterEncoder.default, headers: header).response { response in
            
            switch(response.result) {
            case .success(_):
                
                if response.data != nil {
                    let json = JSON(response.data!)
                    debugPrint("json data" , json)
                }
                completionHandler(response.data, nil)
                break
            case .failure(_):
                debugPrint("json data fails" )
                completionHandler(response.data,response.error as NSError?)
                break
            }
        }
    }
    func requestPostMainEncrept(serviceName:String,parameters: [String:String]?, completionHandler: @escaping (Data?, NSError?) -> ()) {
      //  let header = basevc.getHeaders()
            
       // debugPrint("hgsdh" , mainUrl+serviceName)
        let url = "\(mainUrl)\(serviceName)"
        debugPrint("url \(url)")
        var param = parameters
        param?.updateValue(basevc.doGetLanguageId() , forKey: "language_id")
        
        /*Alamofire.request(mainUrl + serviceName, method: .post, parameters: param, encoding: URLEncoding.default, headers: header).responseString { (response) in
        
            do {
                let response = try  Utils.aesDecrypt(key: "4c5cfefcc958f1748eb31dcc609736FK", iv: "K8Csuc2GiKvetPZg", message:response.result.value!)
                self.dataDefine = Data(response.utf8)
                             
            } catch {
                debugPrint("parse error")
            }
            switch(response.result) {

            case .success(_):
                if response.result.value != nil{
                    let json = JSON(self.dataDefine)
                    debugPrint("json data" , json)
                    completionHandler(self.dataDefine,nil)
                }
                break

            case .failure(_):
                completionHandler(nil,response.result.error as NSError?)
                break
            }
        }
        
        AF.request(url, method: .post, parameters: parameters, encoder: URLEncodedFormParameterEncoder.default, headers: header).response { response in
           
            do {
                let response = try  Utils.aesDecrypt(key: "4c5cfefcc958f1748eb31dcc609736FK", iv: "K8Csuc2GiKvetPZg", message:response.result.value!)
                self.dataDefine = Data(response.utf8)
                             
            } catch {
                debugPrint("parse error")
            }
           switch(response.result) {
           case .success(_):
               let json = JSON(response.data!)
               debugPrint("json data" , json)
               
               completionHandler(response.data, nil)
               break
           case .failure(_):
               debugPrint("json data fails" )
               completionHandler(response.data,response.error as NSError?)
               break
           }
       }*/
        
    }
    func requestPostMain(serviceName:String,parameters: [String:String]?, completionHandler: @escaping (Data?, NSError?) -> ()) {
        let header = basevc.getHeaders()
        debugPrint("hgsdh" , mainUrl+serviceName)
        var param = parameters
        param?.updateValue(basevc.doGetLanguageId() , forKey: "language_id")
        debugPrint("params " , param!)
        let url = "\(mainUrl)\(serviceName)"
        debugPrint("url \(url)")
        AF.request(url, method: .post, parameters: param, encoder: URLEncodedFormParameterEncoder.default, headers: header).response { response in
           
           switch(response.result) {
           case .success(_):
               let json = JSON(response.data!)
               debugPrint("json data" , json)
               
               completionHandler(response.data, nil)
               break
           case .failure(_):
               debugPrint("json data fails" )
               completionHandler(response.data,response.error as NSError?)
               break
           }
       }
//        Alamofire.request(mainUrl+serviceName, method: .post, parameters: param, encoding: URLEncoding.default, headers: header).responseJSON { (response:DataResponse<Any>) in
//
//            switch(response.result) {
//
//            case .success(_):
//                if response.result.value != nil{
//                    let json = JSON(response.data!)
//                    debugPrint("json data" , json)
//                    completionHandler(response.data,nil)
//                }
//                break
//
//            case .failure(_):
//                completionHandler(nil,response.result.error as NSError?)
//                break
//
//            }
//        }
        
    }
    func requestPostMultipart(serviceName:String,parameters: [String:Any]?,imagesArray:[UIImage],fileName:String! = "photo",compression :CGFloat!,fileURL:URL! = nil,fileParam:String! = "", completionHandler: @escaping (Data?, NSError?) -> ()) {
        let baseUer = BaseVC().baseUrl()
        let header = basevc.getHeaders()
        var param = parameters
        param?.updateValue(basevc.doGetLanguageId() , forKey: "language_id")
        let url = "\(baseUer)\(serviceName)"
        debugPrint("url \(url)")
//        Alamofire.upload(multipartFormData: { multipartFormData in
//
//            for (key,value) in param! {
//                if let value = value as? String {
//                    multipartFormData.append(value.data(using: String.Encoding.utf8)!, withName: key)
//                }
//            }
//            debugPrint("---------image array count",imagesArray.count,"--------")
//            for image in imagesArray {
//                debugPrint("------image filename \(String(describing: fileName!))[]")
//                if  let imageData = image.jpegData(compressionQuality:compression) {
//                    multipartFormData.append(imageData, withName: "\(String(describing: fileName!))[]", fileName: fileName!, mimeType: "image/*")
//                }
//            }
//            if fileURL != nil {
//                multipartFormData.append(fileURL, withName: fileParam)
//            }
//            debugPrint(multipartFormData)
//        },
//                         to:baseUer+serviceName,headers: header)
//        { (result) in
//            switch result {
//            case .success(let upload, _, _):
//
//                upload.responseJSON { response in
//                    if response.result.value != nil{
//                        let json = JSON(response.data!)
//                        debugPrint("json data" , json)
//                        completionHandler(response.data,nil)
//                    }
//                }
//                break
//            case .failure(let encodingError):
//                debugPrint("fail" , encodingError)
//            }
//        }
        
        AF.upload(multipartFormData: { (multipartFormData) in
            
            for (key,value) in param! {
                if let value = value as? String {
                    multipartFormData.append(value.data(using: String.Encoding.utf8)!, withName: key)
                }
            }
            debugPrint("---------image array count",imagesArray.count,"--------")
            for image in imagesArray {
                debugPrint("------image filename \(String(describing: fileName!))[]")
                if  let imageData = image.jpegData(compressionQuality:compression) {
                    multipartFormData.append(imageData, withName: "\(String(describing: fileName!))[]", fileName: fileName!, mimeType: "image/*")
                }
            }
            if fileURL != nil {
                multipartFormData.append(fileURL, withName: fileParam)
            }
            debugPrint(multipartFormData)
            //             debugPrint(multipartFormData)
        }, to: url, method: .post, headers: header).uploadProgress(queue: .main, closure: { progress in
            
        }).response { (response) in
            
            switch response.result {
            case .success(let resut):
                
                let json = JSON(response.data!)
                debugPrint("json data" , json)
                
                debugPrint("upload success for multipartdata-image result: \(String(describing: resut))")
                completionHandler(response.data, nil)
                
            case .failure(let err):
                debugPrint("upload err multipartdata-image: \(err)")
                completionHandler(response.data, response.error as NSError?)
            }
        }
        
        
    }
    func requestPostMultipartImage(serviceName:String,parameters: [String:Any]?,imageFile:UIImage!,fileName : String!,compression :CGFloat!, completionHandler: @escaping (Data?, NSError?) -> ()) {
        
        let baseUer = BaseVC().baseUrl()
        let header = basevc.getHeaders()
            //["key":BaseVC().apiKey()]
        var param = parameters
        param?.updateValue(basevc.doGetLanguageId() , forKey: "language_id")
        let url = "\(baseUer)\(serviceName)"
        debugPrint("url \(url)")
        AF.upload(multipartFormData: { (multipartFormData) in
            
            for (key,value) in param! {
                if let value = value as? String {
                    multipartFormData.append(value.data(using: String.Encoding.utf8)!, withName: key)
                }
            }
            if imageFile != nil{
                if  let imageData = imageFile.jpegData(compressionQuality:compression) {
                    multipartFormData.append(imageData, withName: fileName, fileName:fileName + ".png" , mimeType: "image/*")
                }
            }
            debugPrint(multipartFormData)
            //             debugPrint(multipartFormData)
        }, to: url, method: .post, headers: header).uploadProgress(queue: .main, closure: { progress in
            
        }).response { (response) in
            
            switch response.result {
            case .success(let resut):
                
                let json = JSON(response.data!)
                debugPrint("json data" , json)
                
                debugPrint("upload success for multipartdata-image result: \(String(describing: resut))")
                completionHandler(response.data, nil)
                
            case .failure(let err):
                debugPrint("upload err multipartdata-image: \(err)")
                completionHandler(response.data, response.error as NSError?)
            }
        }
//        Alamofire.upload(multipartFormData: { multipartFormData in
//
//            for (key,value) in param! {
//                if let value = value as? String {
//                    multipartFormData.append(value.data(using: String.Encoding.utf8)!, withName: key)
//                }
//            }
//            if imageFile != nil{
//                if  let imageData = imageFile.jpegData(compressionQuality:compression) {
//                    multipartFormData.append(imageData, withName: fileName, fileName:fileName + ".png" , mimeType: "image/*")
//                }
//            }
//            debugPrint(multipartFormData)
//        },to:baseUer+serviceName,headers: header)
//        { (result) in
//            switch result {
//            case .success(let upload, _, _):
//
//                upload.responseJSON { response in
//                    if response.result.value != nil{
//                        let json = JSON(response.data!)
//                        debugPrint("json data" , json)
//                        completionHandler(response.data,nil)
//                    }
//                }
//                break
//
//            case .failure(let encodingError):
//                debugPrint("fail" , encodingError)
//            }
//        }
        
        
    }
    func requestPostMultipartMain(serviceName:String,parameters: [String:Any]?,imagesArray:[UIImage],fileName:String!="photo",compression :CGFloat!, completionHandler: @escaping (Data?, NSError?) -> ()) {
        let baseUer = mainUrl
        let header = basevc.getHeaders()
            //["key":BaseVC().apiKey()]
        var param = parameters
        param?.updateValue(basevc.doGetLanguageId() , forKey: "language_id")
        let url = "\(baseUer)\(serviceName)"
        debugPrint("url \(url)")
       
        AF.upload(multipartFormData: { (multipartFormData) in
            
            for (key,value) in param! {
                if let value = value as? String {
                    multipartFormData.append(value.data(using: String.Encoding.utf8)!, withName: key)
                }
            }
            debugPrint(imagesArray.count)
            for image in imagesArray {
                if  let imageData = image.jpegData(compressionQuality:compression) {
                    multipartFormData.append(imageData, withName: "\(fileName ?? "")[]", fileName: "xyz", mimeType: "image/*")
                    
                }
            }
            debugPrint(multipartFormData)
            //             debugPrint(multipartFormData)
        }, to: url, method: .post, headers: header).uploadProgress(queue: .main, closure: { progress in
            
        }).response { (response) in
            
            switch response.result {
            case .success(let resut):
                
                let json = JSON(response.data!)
                debugPrint("json data" , json)
                
                debugPrint("upload success for multipartdata-image result: \(String(describing: resut))")
                completionHandler(response.data, nil)
                
            case .failure(let err):
                debugPrint("upload err multipartdata-image: \(err)")
                completionHandler(response.data, response.error as NSError?)
            }
        }
        
//        Alamofire.upload(multipartFormData: { multipartFormData in
//
//            for (key,value) in param! {
//                if let value = value as? String {
//                    multipartFormData.append(value.data(using: String.Encoding.utf8)!, withName: key)
//                }
//            }
//            debugPrint(imagesArray.count)
//            for image in imagesArray {
//                if  let imageData = image.jpegData(compressionQuality:compression) {
//                    multipartFormData.append(imageData, withName: "\(fileName ?? "")[]", fileName: "xyz", mimeType: "image/*")
//
//                }
//            }
//            debugPrint(multipartFormData)
//        },to:baseUer+serviceName,headers: header)
//        { (result) in
//            switch result {
//            case .success(let upload, _, _):
//
//                upload.responseJSON { response in
//                    if response.result.value != nil{
//                        let json = JSON(response.data!)
//                        debugPrint("json data" , json)
//                        completionHandler(response.data,nil)
//                    }
//                }
//                break
//
//            case .failure(let encodingError):
//                debugPrint("fail" , encodingError)
//            }
//        }
    }
    func requestPostMultipartDocument(serviceName:String,parameters: [String:Any]?,fileURL:URL,fileParam: String,compression :CGFloat!, completionHandler: @escaping (Data?, NSError?) -> ()) {
        
        let baseUer = BaseVC().baseUrl()
        let header = basevc.getHeaders()
        var param = parameters
        param?.updateValue(basevc.doGetLanguageId() , forKey: "language_id")
      
        let url = "\(baseUer)\(serviceName)"
        debugPrint("url \(url)")
        
        AF.upload(multipartFormData: { (multipartFormData) in
            
            for (key,value) in param! {
                if let value = value as? String {
                    multipartFormData.append(value.data(using: String.Encoding.utf8)!, withName: key)
                }
            }
            multipartFormData.append(fileURL, withName: fileParam)
            debugPrint(multipartFormData)
            //             debugPrint(multipartFormData)
        }, to: url, method: .post, headers: header).uploadProgress(queue: .main, closure: { progress in
            
        }).response { (response) in
            
            switch response.result {
            case .success(let resut):
                
                let json = JSON(response.data!)
                debugPrint("json data" , json)
                
                debugPrint("upload success for multipartdata-image result: \(String(describing: resut))")
                completionHandler(response.data, nil)
                
            case .failure(let err):
                debugPrint("upload err multipartdata-image: \(err)")
                completionHandler(response.data, response.error as NSError?)
            }
        }
        
        
//        Alamofire.upload(multipartFormData: { multipartFormData in
//
//            for (key,value) in param! {
//                if let value = value as? String {
//                    multipartFormData.append(value.data(using: String.Encoding.utf8)!, withName: key)
//                }
//            }
//            multipartFormData.append(fileURL, withName: fileParam)
//
//        },to:baseUer+serviceName,headers: header)
//        { (result) in
//            switch result {
//            case .success(let upload, _, _):
//
//                upload.responseJSON { response in
//                    if response.result.value != nil{
//                        let json = JSON(response.data!)
//                        debugPrint("json data" , json)
//                        completionHandler(response.data,nil)
//                    }
//                }
//                break
//
//            case .failure(let encodingError):
//                debugPrint(encodingError)
//            }
//        }
    }
    func requestPostMultipartparms(serviceName:String,parameters: [String:Any]?,fileURL:URL!,compression :CGFloat!,FileName:String!, completionHandler: @escaping (Data?, NSError?) -> ()) {
        let baseUer = BaseVC().baseUrl()
        let header = basevc.getHeaders()
            //["key":BaseVC().apiKey()]
        var param = parameters
        param?.updateValue(basevc.doGetLanguageId() , forKey: "language_id")
        let url = "\(baseUer)\(serviceName)"
        debugPrint("url \(url)")
        AF.upload(multipartFormData: { (multipartFormData) in
            
            for (key,value) in param! {
                if let value = value as? String {
                    multipartFormData.append(value.data(using: String.Encoding.utf8)!, withName: key)
                }
            }
            if fileURL != nil{
                multipartFormData.append(fileURL, withName: FileName)
            }
            debugPrint(multipartFormData)
            //             debugPrint(multipartFormData)
        }, to: url, method: .post, headers: header).uploadProgress(queue: .main, closure: { progress in
            
        }).response { (response) in
            
            switch response.result {
            case .success(let resut):
                
                let json = JSON(response.data!)
                debugPrint("json data" , json)
                
                debugPrint("upload success for multipartdata-image result: \(String(describing: resut))")
                completionHandler(response.data, nil)
                
            case .failure(let err):
                debugPrint("upload err multipartdata-image: \(err)")
                completionHandler(response.data, response.error as NSError?)
            }
        }
        
        
//        Alamofire.upload(multipartFormData: { multipartFormData in
//
//            for (key,value) in param! {
//                if let value = value as? String {
//                    multipartFormData.append(value.data(using: String.Encoding.utf8)!, withName: key)
//                }
//            }
//            if fileURL != nil{
//                multipartFormData.append(fileURL, withName: FileName)
//            }
//
//
//        },to:baseUer+serviceName,headers: header)
//        { (result) in
//            switch result {
//            case .success(let upload, _, _):
//
//                upload.responseJSON { response in
//                    if response.result.value != nil{
//                        let json = JSON(response.data!)
//                        debugPrint("json data" , json)
//                        completionHandler(response.data,nil)
//                    }
//                }
//                break
//
//            case .failure(let encodingError):
//                debugPrint(encodingError)
//            }
//        }
    }
    
    func requestPostMultipartWithArryaImage(serviceName:String,parameters: [String:Any]?,tenant_doc:[URL],prv_doc:[URL],compression :CGFloat! , baseUrl : String! = "",Arrfname:[String]!,Arrlname:[String],Arrmobile:[String],ArrRelation:[String],ArrCountrycode:[String], completionHandler: @escaping (Data?, NSError?) -> ()) {
        let baseUer = baseUrl == "" ? BaseVC().baseUrl() : baseUrl
        let header = basevc.getHeaders()
            //["key":BaseVC().apiKey()]
        //debugPrint("base url",baseUrl)
        var param = parameters
        param?.updateValue(basevc.doGetLanguageId() , forKey: "language_id")
        let url = "\(baseUer ?? "")\(serviceName)"
        debugPrint("url \(url)")
        
      
        AF.upload(multipartFormData: { (multipartFormData) in
            
            for (key,value) in param! {
                          if let value = value as? String {
                              multipartFormData.append(value.data(using: String.Encoding.utf8)!, withName: key)
                          }
                      }
                      if tenant_doc.count > 0  {
                          for image in tenant_doc {
                              //                if  let imageData = image.jpegData(compressionQuality:compression) {
                              //                    multipartFormData.append(imageData, withName: "tenant_doc[]", fileName: "xyz.png", mimeType: "image/*")
                              //
                              //                }
                              multipartFormData.append(image, withName: "tenant_doc[]")
                          }
                      }
          
                      if prv_doc.count > 0  {
                          for image in prv_doc {
                              //                if  let imageData = image.jpegData(compressionQuality:compression) {
                              //                    multipartFormData.append(imageData, withName: "prv_doc[]", fileName: "xyz.png", mimeType: "image/*")
                              //
                              //                }
                              multipartFormData.append(image, withName: "prv_doc[]")
                          }
                      }
                      for item in Arrfname {
                           multipartFormData.append(item.data(using: String.Encoding.utf8)!, withName: "family_first_name[]")
                      }
                      for item in Arrlname {
                           multipartFormData.append(item.data(using: String.Encoding.utf8)!, withName: "family_last_name[]")
                      }
                      for item in Arrmobile {
                           multipartFormData.append(item.data(using: String.Encoding.utf8)!, withName: "family_mobile[]")
                      }
                      for item in ArrRelation {
                           multipartFormData.append(item.data(using: String.Encoding.utf8)!, withName: "family_relation_name[]")
                      }
                      for item in ArrCountrycode {
                           multipartFormData.append(item.data(using: String.Encoding.utf8)!, withName: "family_country_code[]")
                      }
                      debugPrint("'tenant_doc   ", tenant_doc.count)
                      debugPrint("prv_doc  " ,prv_doc.count)
            //             debugPrint(multipartFormData)
        }, to: url, method: .post, headers: header).uploadProgress(queue: .main, closure: { progress in
            
        }).response { (response) in
            
            switch response.result {
            case .success(let resut):
                
                let json = JSON(response.data!)
                debugPrint("json data" , json)
                
                debugPrint("upload success for multipartdata-image result: \(String(describing: resut))")
                completionHandler(response.data, nil)
                
            case .failure(let err):
                debugPrint("upload err multipartdata-image: \(err)")
                completionHandler(response.data, response.error as NSError?)
            }
        }
//        Alamofire.upload(multipartFormData: { multipartFormData in
//
//            for (key,value) in param! {
//                if let value = value as? String {
//                    multipartFormData.append(value.data(using: String.Encoding.utf8)!, withName: key)
//                }
//            }
//            if tenant_doc.count > 0  {
//                for image in tenant_doc {
//                    //                if  let imageData = image.jpegData(compressionQuality:compression) {
//                    //                    multipartFormData.append(imageData, withName: "tenant_doc[]", fileName: "xyz.png", mimeType: "image/*")
//                    //
//                    //                }
//                    multipartFormData.append(image, withName: "tenant_doc[]")
//                }
//            }
//
//            if prv_doc.count > 0  {
//                for image in prv_doc {
//                    //                if  let imageData = image.jpegData(compressionQuality:compression) {
//                    //                    multipartFormData.append(imageData, withName: "prv_doc[]", fileName: "xyz.png", mimeType: "image/*")
//                    //
//                    //                }
//                    multipartFormData.append(image, withName: "prv_doc[]")
//                }
//            }
//            for item in Arrfname {
//                 multipartFormData.append(item.data(using: String.Encoding.utf8)!, withName: "family_first_name[]")
//            }
//            for item in Arrlname {
//                 multipartFormData.append(item.data(using: String.Encoding.utf8)!, withName: "family_last_name[]")
//            }
//            for item in Arrmobile {
//                 multipartFormData.append(item.data(using: String.Encoding.utf8)!, withName: "family_mobile[]")
//            }
//            for item in ArrRelation {
//                 multipartFormData.append(item.data(using: String.Encoding.utf8)!, withName: "family_relation_name[]")
//            }
//            for item in ArrCountrycode {
//                 multipartFormData.append(item.data(using: String.Encoding.utf8)!, withName: "family_country_code[]")
//            }
//            debugPrint("'tenant_doc   ", tenant_doc.count)
//            debugPrint("prv_doc  " ,prv_doc.count)
//
//            debugPrint(multipartFormData)
//
//
//
//        },to:baseUer!+serviceName,headers: header)
//        { (result) in
//            switch result {
//            case .success(let upload, _, _):
//
//                upload.responseJSON { response in
//                    if response.result.value != nil{
//                        let json = JSON(response.data!)
//                        debugPrint("json data" , json)
//                        completionHandler(response.data,nil)
//                    }
//                }
//                break
//
//            case .failure(let encodingError):
//                debugPrint("fail" , encodingError)
//            }
//        }
    }
    func requestPostMultipartImageAndVideo(serviceName:String,parameters: [String:Any]?,imagesArray:[UIImage],fileName:String! = "photo",compression :CGFloat!,fileURL:URL!,imageFileParam : String,fileParam : String, completionHandler: @escaping (Data?, NSError?) -> ()) {
        
        
        let baseUer = BaseVC().baseUrl()
        let header = basevc.getHeaders()
            //["key":BaseVC().apiKey()]
        var param = parameters
        param?.updateValue(basevc.doGetLanguageId() , forKey: "language_id")
      
        
        let url = "\(baseUer)\(serviceName)"
        debugPrint("url \(url)")
        
        AF.upload(multipartFormData: { (multipartFormData) in
            
            for (key,value) in param! {
                if let value = value as? String {
                    multipartFormData.append(value.data(using: String.Encoding.utf8)!, withName: key)
                }
            }
            if fileURL != nil{
                multipartFormData.append(fileURL, withName: fileParam)
            }
            debugPrint("---------image array count",imagesArray.count,"--------")
            for image in imagesArray {
                debugPrint("------image filename \(String(describing: fileName!))")
                if  let imageData = image.jpegData(compressionQuality:compression) {
                    multipartFormData.append(imageData, withName: "\(String(describing: fileName!))", fileName: fileName!, mimeType: "image/*")
                }
            }
            
            debugPrint(multipartFormData)
            //             debugPrint(multipartFormData)
        }, to: url, method: .post, headers: header).uploadProgress(queue: .main, closure: { progress in
            
        }).response { (response) in
            
            switch response.result {
            case .success(let resut):
                
                let json = JSON(response.data!)
                debugPrint("json data" , json)
                
                debugPrint("upload success for multipartdata-image result: \(String(describing: resut))")
                completionHandler(response.data, nil)
                
            case .failure(let err):
                debugPrint("upload err multipartdata-image: \(err)")
                completionHandler(response.data, response.error as NSError?)
            }
        }
        
//        Alamofire.upload(multipartFormData: { multipartFormData in
//
//            for (key,value) in param! {
//                if let value = value as? String {
//                    multipartFormData.append(value.data(using: String.Encoding.utf8)!, withName: key)
//                }
//            }
//            if fileURL != nil{
//                multipartFormData.append(fileURL, withName: fileParam)
//            }
//            debugPrint("---------image array count",imagesArray.count,"--------")
//            for image in imagesArray {
//                debugPrint("------image filename \(String(describing: fileName!))")
//                if  let imageData = image.jpegData(compressionQuality:compression) {
//                    multipartFormData.append(imageData, withName: "\(String(describing: fileName!))", fileName: fileName!, mimeType: "image/*")
//                }
//            }
//            debugPrint(multipartFormData)
//        },
//                         to:baseUer+serviceName,headers: header)
//        { (result) in
//            switch result {
//            case .success(let upload, _, _):
//
//                upload.responseJSON { response in
//                    if response.result.value != nil{
//                        let json = JSON(response.data!)
//                        debugPrint("json data" , json)
//                        completionHandler(response.data,nil)
//                    }
//                }
//                break
//            case .failure(let encodingError):
//                debugPrint("fail" , encodingError)
//            }
//        }
    
    }
    func requestPostMultipartImageAndAudio(serviceName:String,parameters: [String:Any]?,fileURL:URL!,compression :CGFloat!,imageFile:UIImage! , fileParam : String,imageFileParam : String, completionHandler: @escaping (Data?, NSError?) -> ()) {

        let baseUer = BaseVC().baseUrl()
        let header = basevc.getHeaders()
            //["key":BaseVC().apiKey()]
        var param = parameters
        param?.updateValue(basevc.doGetLanguageId() , forKey: "language_id")
      
        let url = "\(baseUer)\(serviceName)"
        debugPrint("url \(url)")
        //baseUer+serviceName
        AF.upload(multipartFormData: { (multipartFormData) in
            
            for (key,value) in param! {
                if let value = value as? String {
                    multipartFormData.append(value.data(using: String.Encoding.utf8)!, withName: key)
                }
            }
            if fileURL != nil{
                multipartFormData.append(fileURL, withName: fileParam)
            }
            if imageFile != nil{
                if  let imageData = imageFile.jpegData(compressionQuality:compression) {
                    multipartFormData.append(imageData, withName: imageFileParam, fileName:"xyz.png" , mimeType: "image/*")
                }
            }
            
            debugPrint(multipartFormData)
            //             debugPrint(multipartFormData)
        }, to: url, method: .post, headers: header).uploadProgress(queue: .main, closure: { progress in
            
        }).response { (response) in
            
            switch response.result {
            case .success(let resut):
                
                let json = JSON(response.data!)
                debugPrint("json data" , json)
                
                debugPrint("upload success for multipartdata-image result: \(String(describing: resut))")
                completionHandler(response.data, nil)
                
            case .failure(let err):
                debugPrint("upload err multipartdata-image: \(err)")
                completionHandler(response.data, response.error as NSError?)
            }
        }
        
        
        
//        Alamofire.upload(multipartFormData: { multipartFormData in
//
//            for (key,value) in param! {
//                if let value = value as? String {
//                    multipartFormData.append(value.data(using: String.Encoding.utf8)!, withName: key)
//                }
//            }
//            if fileURL != nil{
//                multipartFormData.append(fileURL, withName: fileParam)
//            }
//            if imageFile != nil{
//                if  let imageData = imageFile.jpegData(compressionQuality:compression) {
//                    multipartFormData.append(imageData, withName: imageFileParam, fileName:"xyz.png" , mimeType: "image/*")
//                }
//            }
//
//        },to:baseUer+serviceName,headers: header)
//        { (result) in
//            switch result {
//            case .success(let upload, _, _):
//
//                upload.responseJSON { response in
//                    if response.result.value != nil{
//                        let json = JSON(response.data!)
//                        debugPrint("json data" , json)
//                        completionHandler(response.data,nil)
//                    }
//                }
//                break
//
//            case .failure(let encodingError):
//                debugPrint(encodingError)
//            }
//        }
    }

    func requestPostCommon(serviceName:String,parameters: [String:String]?, completionHandler: @escaping (Data?, NSError?) -> ()) {
        let header = basevc.getHeaders()
            //["key":BaseVC().apiKey()]
        debugPrint("header",header)
      //  debugPrint("hgsdh" , commonURL+serviceName)
        var param = parameters
        param?.updateValue(basevc.doGetLanguageId() , forKey: "language_id")
        debugPrint("param",param ?? ["":""])
      
        let url = "\(commonURL)\(serviceName)"
       debugPrint("url \(url)")
        AF.request(url, method: .post, parameters: param, encoder: URLEncodedFormParameterEncoder.default, headers: header).response { response in
           
           switch(response.result) {
           case .success(_):
               let json = JSON(response.data!)
               debugPrint("json data" , json)
               
               completionHandler(response.data, nil)
               break
           case .failure(_):
               debugPrint("json data fails" )
               completionHandler(response.data,response.error as NSError?)
               break
           }
       }
    }
    
    
    
//    func requestPostMyAssociation(serviceName:String,parameters: [String:String]?, completionHandler: @escaping (Data?, NSError?) -> ()) {
//            let header = basevc.getHeaders()
//                //["key":BaseVC().apiKey()]
//            debugPrint("header",header)
//          //  debugPrint("hgsdh" , commonURL+serviceName)
//            var param = parameters
//            param?.updateValue(basevc.doGetLanguageId() , forKey: "language_id")
//            debugPrint("param",param ?? ["":""])
//
//            let url = "\(RequestSocietyURL)\(serviceName)"
//           debugPrint("url \(url)")
//            AF.request(url, method: .post, parameters: param, encoder: URLEncodedFormParameterEncoder.default, headers: header).response { response in
//
//               switch(response.result) {
//               case .success(_):
//                   let json = JSON(response.data!)
//                   debugPrint("json data" , json)
//
//                   completionHandler(response.data, nil)
//                   break
//               case .failure(_):
//                   debugPrint("json data fails" )
//                   completionHandler(response.data,response.error as NSError?)
//                   break
//               }
//
//        }
//
//    }
    
    
    func requestPostCommonMultipartArrayImage(serviceName:String,parameters: [String:Any]?,imageFile:UIImage!,fileName : String!,compression :CGFloat!, completionHandler: @escaping (Data?, NSError?) -> ()) {
        let header = basevc.getHeaders()
            //["key":BaseVC().apiKey()]
        var param = parameters
        param?.updateValue(basevc.doGetLanguageId() , forKey: "language_id")
        debugPrint("param",param ?? ["":""])
        let url = "\(commonURL)\(serviceName)"
        debugPrint("url \(url)")
        AF.upload(multipartFormData: { (multipartFormData) in
            
            for (key,value) in param! {
                if let value = value as? String {
                    multipartFormData.append(value.data(using: String.Encoding.utf8)!, withName: key)
                }
            }
            if  let imageData = imageFile.jpegData(compressionQuality:compression) {
                multipartFormData.append(imageData, withName: fileName, fileName:fileName + ".png" , mimeType: "image/*")
            }
            debugPrint(multipartFormData)
            //             debugPrint(multipartFormData)
        }, to: url, method: .post, headers: header).uploadProgress(queue: .main, closure: { progress in
            
        }).response { (response) in
            
            switch response.result {
            case .success(let resut):
                
                let json = JSON(response.data!)
                debugPrint("json data" , json)
                
                debugPrint("upload success for multipartdata-image result: \(String(describing: resut))")
                completionHandler(response.data, nil)
                
            case .failure(let err):
                debugPrint("upload err multipartdata-image: \(err)")
                completionHandler(response.data, response.error as NSError?)
            }
        }
        
        
//        Alamofire.upload(multipartFormData: { multipartFormData in
//
//            for (key,value) in param! {
//                if let value = value as? String {
//                    multipartFormData.append(value.data(using: String.Encoding.utf8)!, withName: key)
//                }
//            }
//            if  let imageData = imageFile.jpegData(compressionQuality:compression) {
//                multipartFormData.append(imageData, withName: fileName, fileName:fileName + ".png" , mimeType: "image/*")
//            }
//            debugPrint(multipartFormData)
//        },to:commonURL+serviceName,headers: header)
//        { (result) in
//            switch result {
//            case .success(let upload, _, _):
//
//                upload.responseJSON { response in
//                    if response.result.value != nil{
//                        let json = JSON(response.data!)
//                        debugPrint("json data" , json)
//                        completionHandler(response.data,nil)
//                    }
//                }
//                break
//
//            case .failure(let encodingError):
//                debugPrint("fail" , encodingError)
//            }
//        }
    }
    func requestPostCommonMultipart(serviceName:String,parameters: [String:Any]?,imagesArray:[UIImage],compression :CGFloat!, completionHandler: @escaping (Data?, NSError?) -> ()) {
        let header = basevc.getHeaders()
            //["key":BaseVC().apiKey()]
        debugPrint("ddd = " , commonURL+serviceName)
        var param = parameters
        param?.updateValue(basevc.doGetLanguageId() , forKey: "language_id")
        debugPrint("param",param ?? ["":""])
        let url = "\(commonURL)\(serviceName)"
        debugPrint("url \(url)")
      
        AF.upload(multipartFormData: { (multipartFormData) in
            
            for (key,value) in param! {
                if let value = value as? String {
                    multipartFormData.append(value.data(using: String.Encoding.utf8)!, withName: key)
                }
            }
            debugPrint(imagesArray.count)
            if imagesArray.count > 0 {
                for image in imagesArray {
                    if  let imageData = image.jpegData(compressionQuality:compression) {
                        multipartFormData.append(imageData, withName: "photo[]", fileName: "xyz.png", mimeType: "image/*")
                    }
                }
            }
            debugPrint(multipartFormData)
            //             debugPrint(multipartFormData)
        }, to: url, method: .post, headers: header).uploadProgress(queue: .main, closure: { progress in
            
        }).response { (response) in
            
            switch response.result {
            case .success(let resut):
                
                let json = JSON(response.data!)
                debugPrint("json data" , json)
                
                debugPrint("upload success for multipartdata-image result: \(String(describing: resut))")
                completionHandler(response.data, nil)
                
            case .failure(let err):
                debugPrint("upload err multipartdata-image: \(err)")
                completionHandler(response.data, response.error as NSError?)
            }
        }
        
//        Alamofire.upload(multipartFormData: { multipartFormData in
//
//            for (key,value) in param! {
//                if let value = value as? String {
//                    multipartFormData.append(value.data(using: String.Encoding.utf8)!, withName: key)
//                }
//            }
//            debugPrint(imagesArray.count)
//            if imagesArray.count > 0 {
//                for image in imagesArray {
//                    if  let imageData = image.jpegData(compressionQuality:compression) {
//                        multipartFormData.append(imageData, withName: "photo[]", fileName: "xyz.png", mimeType: "image/*")
//                    }
//                }
//            }
//
//            debugPrint(multipartFormData)
//        },
//                         to:commonURL+serviceName,headers: header)
//        { (result) in
//            switch result {
//            case .success(let upload, _, _):
//
//                upload.responseJSON { response in
//                    if response.result.value != nil{
//                        let json = JSON(response.data!)
//                        debugPrint("json data" , json)
//                        completionHandler(response.data,nil)
//                    }
//                }
//                break
//            case .failure(let encodingError):
//                debugPrint("fail" , encodingError)
//            }
//        }
    }
    

    func requestPostThirdPartyNew(serviceName:String,parameters: [String:String]?, completionHandler: @escaping (Data?, NSError?) -> ()) {
        let headers : HTTPHeaders = ["Authorization": "18d1cbe9-f4bb-47c0-b977-ca6a3abbd88f", "Content-Type": "application/json"]
        debugPrint("header",headers)
        debugPrint("hgsdh" , thirdpartyURL+serviceName)
        let url = "\(thirdpartyURL)\(serviceName)"
        AF.request(url, method: .post, parameters: parameters, encoder: URLEncodedFormParameterEncoder.default, headers: headers).response { response in
           
           switch(response.result) {
           case .success(_):
               let json = JSON(response.data!)
               debugPrint("json data" , json)
               
               completionHandler(response.data, nil)
               break
           case .failure(_):
               debugPrint("json data fails" )
               completionHandler(response.data,response.error as NSError?)
               break
           }
       }
//        Alamofire.request(thirdpartyURL+serviceName, method: .post, parameters: parameters, encoding: JSONEncoding.default, headers: headers).responseJSON { (response:DataResponse<Any>) in
//
//            switch(response.result) {
//
//            case .success(_):
//                if response.result.value != nil{
////                    debugPrint(response)
//                    let json = JSON(response.data!)
//                    debugPrint("json data" , json)
//                    completionHandler(response.data,nil)
//                }
//                break
//
//            case .failure(_):
//                debugPrint(response)
//                completionHandler(nil,response.result.error as NSError?)
//                break
//
//            }
//        }
    }
    
    func requestPostThirdPartyForRawData(serviceName:String,parameters: [String:String]?, completionHandler: @escaping (Data?, NSError?) -> ()) {
        let headers : HTTPHeaders = ["Authorization": "18d1cbe9-f4bb-47c0-b977-ca6a3abbd88f", "Content-Type": "application/json"]
        debugPrint("header",headers)
        debugPrint("hgsdh" , thirdpartyURL+serviceName)
        
        let url = "\(thirdpartyURL)\(serviceName)"
        AF.request(url, method: .post, parameters: parameters, encoder: URLEncodedFormParameterEncoder.default, headers: headers).response { response in
           
           switch(response.result) {
           case .success(_):
               let json = JSON(response.data!)
               debugPrint("json data" , json)
               
               completionHandler(response.data, nil)
               break
           case .failure(_):
               debugPrint("json data fails" )
               completionHandler(response.data,response.error as NSError?)
               break
           }
       }
//        Alamofire.request(thirdpartyURL+serviceName, method: .post, parameters: parameters, encoding: JSONEncoding.default, headers: headers).responseJSON { (response:DataResponse<Any>) in
//            switch(response.result) {
//            case .success(_):
//                if response.result.value != nil{
//                    debugPrint(response)
//                    let json = JSON(response.data!)
//                    debugPrint("json data" , json)
//                    completionHandler(response.data,nil)
//                }
//                break
//
//            case .failure(_):
//                debugPrint(response)
//                completionHandler(nil,response.result.error as NSError?)
//                break
//
//            }
//        }
    }
    
    func requestPostMultipartWithParam(serviceName:String, baseUer:String! = BaseVC().baseUrl(),parameters: [String:Any]?,doc_array:[UIImage],fileNameParam : String,compression :CGFloat!,mesgData : [String], completionHandler: @escaping (Data?, NSError?) -> ()) {
           let header = basevc.getHeaders()
            //["key":BaseVC().apiKey()]
           
        var param = parameters
        param?.updateValue(basevc.doGetLanguageId() , forKey: "language_id")
        debugPrint("param",param ?? ["":""])
        let url = "\(baseUer ?? "")\(serviceName)"
        debugPrint("url \(url)")
        
        AF.upload(multipartFormData: { (multipartFormData) in
            
            for (key,value) in param! {
                if let value = value as? String {
                    multipartFormData.append(value.data(using: String.Encoding.utf8)!, withName: key)
                }
            }
            debugPrint(doc_array.count)
//            for image in doc_array {
//                debugPrint("ddd path " , image)
//                multipartFormData.append(image, withName: fileNameParam)
//            }
            for image in doc_array {
                            //debugPrint("------image filename \(String(describing: fileNameParam!))[]")
                            if  let imageData = image.jpegData(compressionQuality:compression) {
                                multipartFormData.append(imageData, withName: "\(String(describing: fileNameParam))", fileName: fileNameParam, mimeType: "image/*")
                            }
                        }
            for item in mesgData {
                multipartFormData.append(item.data(using: String.Encoding.utf8)!, withName: "msg_data[]")
            }
            
            debugPrint(multipartFormData)
            //             debugPrint(multipartFormData)
        }, to: url, method: .post, headers: header).uploadProgress(queue: .main, closure: { progress in
            
        }).response { (response) in
            
            switch response.result {
            case .success(let resut):
                
                let json = JSON(response.data!)
                debugPrint("json data" , json)
                
                debugPrint("upload success for multipartdata-image result: \(String(describing: resut))")
                completionHandler(response.data, nil)
                
            case .failure(let err):
                debugPrint("upload err multipartdata-image: \(err)")
                completionHandler(response.data, response.error as NSError?)
            }
        }
//           Alamofire.upload(multipartFormData: { multipartFormData in
//
//               for (key,value) in param! {
//                   if let value = value as? String {
//                       multipartFormData.append(value.data(using: String.Encoding.utf8)!, withName: key)
//                   }
//               }
//               debugPrint(doc_array.count)
//            for image in doc_array {
//                debugPrint("ddd path " , image)
//                multipartFormData.append(image, withName: fileNameParam)
//            }
//            for item in mesgData {
//                 multipartFormData.append(item.data(using: String.Encoding.utf8)!, withName: "msg_data[]")
//            }
//               debugPrint(multipartFormData)
//           },
//                            to:baseUer+serviceName,headers: header)
//           { (result) in
//               switch result {
//               case .success(let upload, _, _):
//
//                   upload.responseJSON { response in
//                       if response.result.value != nil{
//                           let json = JSON(response.data!)
//                           debugPrint("json data" , json)
//                           completionHandler(response.data,nil)
//                       }
//                   }
//                   break
//               case .failure(let encodingError):
//                   debugPrint("fail" , encodingError)
//               }
//           }
       }
    
    func requestPostMultipartParmsCommon(serviceName:String,parameters: [String:Any]?,fileURL:URL,compression :CGFloat!,FileName:String!, completionHandler: @escaping (Data?, NSError?) -> ()) {
        let baseUer = commonURL
        let header = basevc.getHeaders()
            //["key":BaseVC().apiKey()]
        var param = parameters
        param?.updateValue(basevc.doGetLanguageId() , forKey: "language_id")
        debugPrint("param",param ?? ["":""])
        let url = "\(baseUer)\(serviceName)"
        debugPrint("url \(url)")
        
        AF.upload(multipartFormData: { (multipartFormData) in
            
            for (key,value) in param! {
                if let value = value as? String {
                    multipartFormData.append(value.data(using: String.Encoding.utf8)!, withName: key)
                }
            }
            multipartFormData.append(fileURL, withName: FileName)
            
            debugPrint(multipartFormData)
            //             debugPrint(multipartFormData)
        }, to: url, method: .post, headers: header).uploadProgress(queue: .main, closure: { progress in
            
        }).response { (response) in
            
            switch response.result {
            case .success(let resut):
                
                let json = JSON(response.data!)
                debugPrint("json data" , json)
                
                debugPrint("upload success for multipartdata-image result: \(String(describing: resut))")
                completionHandler(response.data, nil)
                
            case .failure(let err):
                debugPrint("upload err multipartdata-image: \(err)")
                completionHandler(response.data, response.error as NSError?)
            }
        }
//        Alamofire.upload(multipartFormData: { multipartFormData in
//
//            for (key,value) in param! {
//                if let value = value as? String {
//                    multipartFormData.append(value.data(using: String.Encoding.utf8)!, withName: key)
//                }
//            }
//            multipartFormData.append(fileURL, withName: FileName)
//
//        },to:baseUer+serviceName,headers: header)
//        { (result) in
//            switch result {
//            case .success(let upload, _, _):
//
//                upload.responseJSON { response in
//                    if response.result.value != nil{
//                        let json = JSON(response.data!)
//                        debugPrint("json data" , json)
//                        completionHandler(response.data,nil)
//                    }
//                }
//                break
//
//            case .failure(let encodingError):
//                debugPrint(encodingError)
//            }
//        }
    }
 
    
    
    func requestPostMultipartWithFileArryaImage(serviceName:String,parameters: [String:Any]?,doc_array:[URL],paramName : String ,compression :CGFloat!, completionHandler: @escaping (Data?, NSError?) -> ()) {
        let baseUer = BaseVC().baseUrl()
        let header = basevc.getHeaders()
        //["key":BaseVC().apiKey()]
        var param = parameters
        param?.updateValue(basevc.doGetLanguageId() , forKey: "language_id")
        debugPrint("param",param ?? ["":""])
        let url = "\(baseUer)\(serviceName)"
        debugPrint("url \(url)")
        
        AF.upload(multipartFormData: { (multipartFormData) in
            
            for (key,value) in param! {
                if let value = value as? String {
                    multipartFormData.append(value.data(using: String.Encoding.utf8)!, withName: key)
                }
            }
            for image in doc_array {
                debugPrint("ddd path " , image)
                multipartFormData.append(image, withName: paramName)
            }
          
            debugPrint(multipartFormData)
            //             debugPrint(multipartFormData)
        }, to: url, method: .post, headers: header).uploadProgress(queue: .main, closure: { progress in
            
        }).response { (response) in
            
            switch response.result {
            case .success(let resut):
                
                let json = JSON(response.data!)
                debugPrint("json data" , json)
                
                debugPrint("upload success for multipartdata-image result: \(String(describing: resut))")
                completionHandler(response.data, nil)
                
            case .failure(let err):
                debugPrint("upload err multipartdata-image: \(err)")
                completionHandler(response.data, response.error as NSError?)
            }
        }
//        Alamofire.upload(multipartFormData: { multipartFormData in
//
//               for (key,value) in param! {
//                   if let value = value as? String {
//                       multipartFormData.append(value.data(using: String.Encoding.utf8)!, withName: key)
//                   }
//               }
//               for image in doc_array {
//                   debugPrint("ddd path " , image)
//                   multipartFormData.append(image, withName: paramName)
//               }
//
//
//            debugPrint(multipartFormData)
//
//           },to:baseUer+serviceName,headers: header)
//           { (result) in
//               switch result {
//               case .success(let upload, _, _):
//
//                   upload.responseJSON { response in
//                       if response.result.value != nil{
//                           let json = JSON(response.data!)
//                           debugPrint("json data" , json)
//                           completionHandler(response.data,nil)
//                       }
//                   }
//                   break
//
//               case .failure(let encodingError):
//                   debugPrint("fail" , encodingError)
//               }
//           }
       }
    
    func requestPostMultipartArray(serviceName:String,parameters: [String:Any]?,family_user_id : [String],member_relation : [String],paramArray:String, completionHandler: @escaping (Data?, NSError?) -> ()) {
        let baseUer = BaseVC().baseUrl()
        let header = basevc.getHeaders()
            //["key":BaseVC().apiKey()]
        var param = parameters
        param?.updateValue(basevc.doGetLanguageId() , forKey: "language_id")
        debugPrint("param",param ?? ["":""])
        let url = "\(baseUer)\(serviceName)"
        debugPrint("url \(url)")
        AF.upload(multipartFormData: { (multipartFormData) in
            for (key,value) in param! {
                if let value = value as? String {
                    multipartFormData.append(value.data(using: String.Encoding.utf8)!, withName: key)
                }
            }
            if family_user_id.count > 0 {
                for item in family_user_id {
                    multipartFormData.append(item.data(using: String.Encoding.utf8)!, withName: paramArray)
                }
            }
            if member_relation.count > 0 {
                for item in member_relation {
                    multipartFormData.append(item.data(using: String.Encoding.utf8)!, withName: "member_relation[]")
                }
            }
            
            debugPrint(multipartFormData)
            //             debugPrint(multipartFormData)
        }, to: url, method: .post, headers: header).uploadProgress(queue: .main, closure: { progress in
            
        }).response { (response) in
            
            switch response.result {
            case .success(let resut):
                
                let json = JSON(response.data!)
                debugPrint("json data" , json)
                
                debugPrint("upload success for multipartdata-image result: \(String(describing: resut))")
                completionHandler(response.data, nil)
                
            case .failure(let err):
                debugPrint("upload err multipartdata-image: \(err)")
                completionHandler(response.data, response.error as NSError?)
            }
        }
//        Alamofire.upload(multipartFormData: { multipartFormData in
//
//            for (key,value) in param! {
//                if let value = value as? String {
//                    multipartFormData.append(value.data(using: String.Encoding.utf8)!, withName: key)
//                }
//            }
//            if family_user_id.count > 0 {
//            for item in family_user_id {
//                 multipartFormData.append(item.data(using: String.Encoding.utf8)!, withName: paramArray)
//            }
//            }
//            if member_relation.count > 0 {
//            for item in member_relation {
//                 multipartFormData.append(item.data(using: String.Encoding.utf8)!, withName: "member_relation[]")
//            }
//            }
//
//            debugPrint(multipartFormData)
//        },to:baseUer+serviceName,headers: header)
//        { (result) in
//            switch result {
//            case .success(let upload, _, _):
//
//                upload.responseJSON { response in
//                    if response.result.value != nil{
//                        let json = JSON(response.data!)
//                        debugPrint("json data" , json)
//                        completionHandler(response.data,nil)
//                    }
//                }
//                break
//
//            case .failure(let encodingError):
//                debugPrint("fail" , encodingError)
//            }
//        }
    }
    
/// ---------------------------
    //   func sendPushNotification(title: String ,body: String ,device:String, completionHandler: @escaping (Data?, NSError?) -> ()) {
//         let   header = ["content_type":"application/json", "Authorization":"key=\(StringConstants.SERVER_KEY)"]
//            let FCM_API = "https://fcm.googleapis.com/fcm/send"
//
//            let notification = ["to":"\(device)",
//                                "notification":["body":body, "title":title, "badge":"0", "sound":"default"],
//                                "data":["body":body, "title":title]] as [String : Any]
//
//
//
//            debugPrint("parmas :  \(notification)")
//
//
//            let url = "\(FCM_API)"
//            debugPrint("url \(url)")
//            AF.request(url, method: .post, parameters: parameters, encoder: URLEncodedFormParameterEncoder.default, headers: headers).response { response in
//
//               switch(response.result) {
//               case .success(_):
//                   let json = JSON(response.data!)
//                   debugPrint("json data" , json)
//
//                   completionHandler(response.data, nil)
//                   break
//               case .failure(_):
//                   debugPrint("json data fails" )
//                   completionHandler(response.data,response.error as NSError?)
//                   break
//               }
//           }
            
            
//            Alamofire.request(FCM_API, method: .post, parameters: notification, encoding: JSONEncoding.default, headers: header).responseJSON { (response:DataResponse<Any>) in
//                switch(response.result) {
//                case .success(_):
//                    if response.result.value != nil {
//                        let json = JSON(response.data!)
//                        debugPrint("json data" , json)
//                        completionHandler(response.data,nil)
//                    }
//                    break
//                case .failure(_):
//    //                let json = JSON(response.data!)
//    //                debugPrint("json data" , json)
//                    completionHandler(response.data,response.result.error as NSError?)
//                    break
//                }
  //          }
   //     }
        
    
    
    
    func doGetLanguageData(serviceName:String,parameters: [String:String]?, completionHandler: @escaping (NSDictionary?, NSError?) -> ()) {
        
        let header = basevc.getHeaders()
            //["key":BaseVC().apiKey()]
        debugPrint("header",header)
        debugPrint("hgsdh" , commonURL+serviceName)
       
        let url = "\(commonURL)\(serviceName)"
        debugPrint("url \(url)")
        AF.request(url, method: .post, parameters: parameters, encoder: URLEncodedFormParameterEncoder.default, headers: header).responseJSON { response in
            
            switch(response.result) {
            case .success(_):
                let json = JSON(response.data!)
                debugPrint("json data" , json)
                
                if let json = response.value{
                    let dict :NSDictionary = json as! NSDictionary
                   // UserDefaults.standard.set(dict, forKey: StringConstants.LANGUAGE_DATA)
                    completionHandler(dict, nil)
                }
                
                break
            case .failure(let error):
                debugPrint("json data fails" )
                completionHandler(nil,error as NSError?)
                break
            }
        }
        
//        Alamofire.request(commonURL+serviceName, method: .post, parameters: parameters, encoding: URLEncoding.default, headers: header).responseJSON { (response:DataResponse<Any>) in
//
//            switch(response.result) {
//
//            case .success(_):
//
//                if let json = response.result.value{
//                    let dict :NSDictionary = json as! NSDictionary
//
//                    UserDefaults.standard.set(dict, forKey: StringConstants.LANGUAGE_DATA)
//                    completionHandler(true, nil)
//                }
//
//                break
//
//            case .failure(_):
//                debugPrint(response)
//                completionHandler(false,response.result.error as NSError?)
//                break
//
//            }
//        }
        
        
        
        
    }
    
}
