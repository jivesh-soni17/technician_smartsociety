//
//  LocalStorage.swift
//  Finca
//
//  Created by Silverwing Technologies on 17/03/21.
//  Copyright © 2021 anjali. All rights reserved.
//

import Foundation

class LocalStorage: NSObject {
    static let instance = LocalStorage()
    
    private let keyAppVersion = "appversionlocal"
    private let keyCountryid = "countryid"
    private let defaults = UserDefaults.standard
    
    func setCurrentAppVersion(versionCode : String) {
        defaults.setValue(versionCode, forKey: keyAppVersion)
    }
    
    func getCurrentAppVersion() -> String {
        return defaults.string(forKey: keyAppVersion) ?? ""
    }
    
    
    
    func setCountryId(versionCode : String) {
        defaults.setValue(versionCode, forKey: keyCountryid)
    }
    
    func getCountryId() -> String {
        return defaults.string(forKey: keyCountryid) ?? ""
    }
}
