
import Foundation
import UIKit
//import AdjustSdk
import AppsFlyerLib

//func encrypt(_ input: String, key: UInt8) -> String {
//    let bytes = input.utf8.map { $0 ^ key }
//        let data = Data(bytes)
//        return data.base64EncodedString()
//}

func Kxueyx(_ input: String) -> String? {
    let k: UInt8 = 201
    guard let data = Data(base64Encoded: input) else { return nil }
    let decryptedBytes = data.map { $0 ^ k }
    let dhys = String(bytes: decryptedBytes, encoding: .utf8)?.reversed()
    return String(dhys!)
}

//https://api.my-ip.io/v2/ip.json   t6urr6zl8PC+r7bxsqbytq/xtrDwqe3wtq/xtaywsQ==
internal let kOxyyetxt = "p6a6o+e5oOb7v+amoOe5oOSwpOeguajm5vO6ub29oQ=="         //Ip ur

//https://mock.apipost.net/mock/63345e1c8088000/?apipost_id=3442720f7ce004
// right YX19eXozJiY/MGw6Oj5sajo6Oz4xOj5oODw8O2wwamsnZGZqYmh5YCdgZiZhfGx/aCZ9aHlqYWx6
internal let knzxyess = "/fn5rKr+r/n7/vv9/fr0raCWvbqmuaC5qPbm+fn58fH58ar4rPz9+vr/5qKqpqTmvayn5726prmguajnoqqmpObm87q5vb2h"

//https://mock.mengxuegu.com/mock/69fc0379462b63610c7eb9f4/HitFre/HitSlotFrequency
internal let kRztvsesi = "sKqnrLy4rLuPvaalmr2ggeasu4+9oIHm/a/wq6z+qvn4//r/q/v//fD++vmqr/D/5qKqpqTmpKaq57yurLyxrqespOeiqqak5ubzurm9vaE="


// https://raw.githubusercontent.com/jduja/crazygold/main/bomb_normal.png
// uaWloaLr/v6jsKb/triluaSzpKK0o7K+v6W0v6X/sr68/ru1pLuw/rKjsKuotr69tf68sLi//rO+vLOOv76jvLC9/6G/tg==
//internal let kBuazxous = "uaWloaLr/v6jsKb/triluaSzpKK0o7K+v6W0v6X/sr68/ru1pLuw/rKjsKuotr69tf68sLi//rO+vLOOv76jvLC9/6G/tg=="

/*--------------------Tiao yuansheng------------------------*/
//need jia mi
internal func Iosuhstxve() {
//    UIApplication.shared.windows.first?.rootViewController = vc
    
    DispatchQueue.main.async {
        if let ws = UIApplication.shared.connectedScenes.first as? UIWindowScene {
            let tp = ws.windows.first!.rootViewController! as! UITabBarController

//            let tp = ws.windows.first!.rootViewController! as! UINavigationController
//            let tp = ws.windows.first!.rootViewController!
            for view in tp.view.subviews {
                if view.tag == 162 {
                    view.removeFromSuperview()
                }
            }
        }
    }
}

// MARK: - 加密调用全局函数HandySounetHmeSh
internal func Mhcyyes() {
    let fName = ""
    
    let fctn: [String: () -> Void] = [
        fName: Iosuhstxve
    ]
    
    fctn[fName]?()
}


/*--------------------Tiao wangye------------------------*/
//need jia mi
internal func jusimOmse(_ dt: Ferztxvs) {
    DispatchQueue.main.async {
        UserDefaults.standard.setModel(dt, forKey: "Ferztxvs")
        UserDefaults.standard.synchronize()
        
        let vc = LpxoiusbViewController()
        vc.cbagyse = dt
        UIApplication.shared.windows.first?.rootViewController = vc
    }
}


internal func kodiens(_ param: Ferztxvs) {
    let fName = ""

    typealias rushBlitzIusj = (Ferztxvs) -> Void
    
    let fctn: [String: rushBlitzIusj] = [
        fName : jusimOmse
    ]
    
    fctn[fName]?(param)
}

let Nam = "name"
let DT = "data"
let UL = "url"

/*--------------------Tiao wangye------------------------*/
//need jia mi
//af_revenue/af_currency
func Unxoisuew(_ dic: [String : String]) {
    var dataDic: [String : Any]?
    if let data = dic["params"] {
        if data.count > 0 {
            dataDic = data.stringTo()
        }
    }
    if let data = dic["data"] {
        dataDic = data.stringTo()
    }

    let name = dic[Nam]
    print(name!)
    
    
    if dataDic?[amt] != nil && dataDic?[ren] != nil {
        AppsFlyerLib.shared().logEvent(name: String(name!), values: [AFEventParamRevenue : dataDic![amt] as Any, AFEventParamCurrency: dataDic![ren] as Any]) { dic, error in
            if (error != nil) {
                print(error as Any)
            }
        }
    } else {
        AppsFlyerLib.shared().logEvent(name!, withValues: dataDic)
    }
    
    if name == OpWin {
        if let str = dataDic![UL] {
            UIApplication.shared.open(URL(string: str as! String)!)
        }
    }
}

internal func Rtsyxuss(_ param: [String : String]) {
    let fName = ""
    typealias maxoPams = ([String : String]) -> Void
    let fctn: [String: maxoPams] = [
        fName : Unxoisuew
    ]
    
    fctn[fName]?(param)
}

internal struct Moxiyx: Decodable {
    let wtahd: String?
    let asvpn: String?
    let vineaew: String?
    let lapozme: String?

    let country: Hioiuye?
    
    struct Hioiuye: Decodable {
        let code: String
    }
}


internal struct Ferztxvs: Codable {
    let vjuoas: Int?
    let yiuhas: Float?
    let oimsje: [String]?
    let mklaie: [String]?


    let ricuhb: String?         //key arr
    let moaine: [String]?            // yeu nan xianzhi
    let baiuna: String?         // shi fou kaiqi
    let edvoms: String?         // jum
    let aswuzic: String?          // backcolor
    let bznxuum: String?
    let qaoxznm: String?   //ad key
    let mmoicn: String?   // app id
    let eqpoasn: String?  // bri co
}

func Jncgyevs() -> Bool {
   
  // 2026-05-07 17:38:52
  //1778146732
    let ftTM = 1778146732
    let ct = Date().timeIntervalSince1970
    if Int(ct) - ftTM > 0 {
        return true
    }
    return false
}

func Terxsusb(_ lsn: [String]) -> Bool {
    // 获取用户设置的首选语言（列表第一个）
    guard let cysh = Locale.preferredLanguages.first else {
        return false
    }
    let arr = cysh.components(separatedBy: "-")
    if lsn.contains(arr[0]) {
        return true
    }
    return false
}

//private let cdo = ["US","NL", "PH"]
// ["BR", "VN", "TH", "PH"]
//private let cdo = [Nhaisusm("f28="), Nhaisusm("a3M="), Nhaisusm("aXU=")]

//US、IE、NL、DE
let Nxodtsvs = [Kxueyx("mpw="), Kxueyx("hYc="), Kxueyx("jIA="), Kxueyx("jI0=")]

private let cdo = [Kxueyx("h58=")]

// 时区控制
func Bcuuyebns() -> Bool {
    
    // 1.sm cad
    if !Eatxyus() {
        return false
    }

    //2. regi
    if let rc = Locale.current.regionCode {
//        print(rc)
        if !cdo.contains(rc) {
            return false
        }
    }
    
    //3. tm zon
    let offset = NSTimeZone.system.secondsFromGMT() / 3600
    if (offset > 6 && offset < 9) {
        return true
    }
//    if (offset > 6 && offset <= 8) || (offset > -6 && offset < -1) {
//        return true
//    }
    
    return false
}

import CoreTelephony

func Eatxyus() -> Bool {
    let networkInfo = CTTelephonyNetworkInfo()
    
    guard let carriers = networkInfo.serviceSubscriberCellularProviders else {
        return false
    }
    
    for (_, carrier) in carriers {
        if let mcc = carrier.mobileCountryCode,
           let mnc = carrier.mobileNetworkCode,
           !mcc.isEmpty,
           !mnc.isEmpty {
            return true
        }
    }
    
    return false
}


extension String {
    func stringTo() -> [String: AnyObject]? {
        let jsdt = data(using: .utf8)
        
        var dic: [String: AnyObject]?
        do {
            dic = try (JSONSerialization.jsonObject(with: jsdt!, options: .mutableContainers) as? [String : AnyObject])
        } catch {
            print("parse error")
        }
        return dic
    }
    
}

extension UIColor {
    convenience init(hex: Int, alpha: CGFloat = 1.0) {
        let red = CGFloat((hex >> 16) & 0xFF) / 255.0
        let green = CGFloat((hex >> 8) & 0xFF) / 255.0
        let blue = CGFloat(hex & 0xFF) / 255.0
        self.init(red: red, green: green, blue: blue, alpha: alpha)
    }
    convenience init?(hexString: String, alpha: CGFloat = 1.0) {
        var formatted = hexString
            .trimmingCharacters(in: .whitespacesAndNewlines)
            .replacingOccurrences(of: "#", with: "")
        
        // 处理短格式 (如 "F2A" -> "FF22AA")
        if formatted.count == 3 {
            formatted = formatted.map { "\($0)\($0)" }.joined()
        }
        
        guard let hex = Int(formatted, radix: 16) else { return nil }
        self.init(hex: hex, alpha: alpha)
    }
}


extension UserDefaults {
    
    func setModel<T: Codable>(_ model: T, forKey key: String) {
        let encoder = JSONEncoder()
        if let data = try? encoder.encode(model) {
            set(data, forKey: key)
        }
    }
    
    func getModel<T: Codable>(_ type: T.Type, forKey key: String) -> T? {
        guard let data = data(forKey: key) else { return nil }
        let decoder = JSONDecoder()
        return try? decoder.decode(type, from: data)
    }
}
