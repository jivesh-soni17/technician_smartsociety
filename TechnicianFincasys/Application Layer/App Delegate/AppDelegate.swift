//
//  AppDelegate.swift
//  TechnicianFincasys
//
//  Created by Amit Gohel on 25/10/21.
//

import UIKit
import Firebase
import UserNotifications
import UserNotificationsUI

@main
class AppDelegate: UIResponder, UIApplicationDelegate {

    var window: UIWindow?
    var viewC: UIViewController!
    let gcmMessageIDKey = "gcm.message_id"

    func application(_ application: UIApplication,
                     didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        FirebaseApp.configure()
        // Set UNUserNotificationCenter delegate synchronously at launch so both
        // foreground notifications and notifications that launch a closed app are delivered.
        UNUserNotificationCenter.current().delegate = self
        Messaging.messaging().delegate = self
        doFirebase(application: application)
        return true
    }

    func doFirebase(application: UIApplication) {
        UNUserNotificationCenter.current().delegate = self
        let authOptions: UNAuthorizationOptions = [.alert, .badge, .sound]
        UNUserNotificationCenter.current().requestAuthorization(options: authOptions) { granted, error in
            if let error = error {
                debugPrint("Notification authorization error: \(error.localizedDescription)")
            }
            debugPrint("Notification permission granted: \(granted)")
            if granted {
                DispatchQueue.main.async {
                    application.registerForRemoteNotifications()
                }
            }
        }
        application.registerForRemoteNotifications()
    }

    // MARK: - UISceneSession Lifecycle

    func application(_ application: UIApplication,
                     configurationForConnecting connectingSceneSession: UISceneSession,
                     options: UIScene.ConnectionOptions) -> UISceneConfiguration {
        return UISceneConfiguration(name: "Default Configuration", sessionRole: connectingSceneSession.role)
    }

    func application(_ application: UIApplication,
                     didDiscardSceneSessions sceneSessions: Set<UISceneSession>) {
    }

    // MARK: - APNs Registration

    func application(_ application: UIApplication,
                     didRegisterForRemoteNotificationsWithDeviceToken deviceToken: Data) {
        Messaging.messaging().apnsToken = deviceToken
    }

    func application(_ application: UIApplication,
                     didFailToRegisterForRemoteNotificationsWithError error: Error) {
        debugPrint("Failed to register for remote notifications: \(error.localizedDescription)")
    }

    // MARK: - Background / Silent Remote Notification

    func application(_ application: UIApplication,
                     didReceiveRemoteNotification userInfo: [AnyHashable: Any],
                     fetchCompletionHandler completionHandler: @escaping (UIBackgroundFetchResult) -> Void) {
        Messaging.messaging().appDidReceiveMessage(userInfo)
        if let messageID = userInfo[gcmMessageIDKey] {
            debugPrint("Remote Message ID: \(messageID)")
        }
        debugPrint(userInfo as Any)
        saveNotificationPayload(userInfo)
        NotificationCenter.default.post(
            name: NSNotification.Name(rawValue: StringConstants.KEY_NOTIFIATION),
            object: nil,
            userInfo: userInfo
        )
        presentLocalNotificationIfDataOnly(userInfo: userInfo)
        completionHandler(.newData)
    }

    // MARK: - Helpers

    private func saveNotificationPayload(_ userInfo: [AnyHashable: Any]) {
        guard let pref = UserDefaults(suiteName: "group.id.gits.notifserviceextension") else { return }
        var plistSafeDict: [String: Any] = [:]
        for (key, value) in userInfo {
            guard let stringKey = key as? String, !(value is NSNull) else { continue }
            if PropertyListSerialization.propertyList(value, isValidFor: .binary) {
                plistSafeDict[stringKey] = value
            }
        }
        if !plistSafeDict.isEmpty {
            pref.set(plistSafeDict, forKey: "NOTIF_DATA")
        }
    }

    private func presentLocalNotificationIfDataOnly(userInfo: [AnyHashable: Any]) {
        // If APNs already includes an alert dictionary/string, iOS displays it automatically
        // in background/closed state and willPresent handles it in foreground.
        if let aps = userInfo["aps"] as? [AnyHashable: Any], aps["alert"] != nil {
            return
        }

        let notificationDict = userInfo["notification"] as? [AnyHashable: Any]
        let title = (userInfo["title"] as? String)
            ?? (notificationDict?["title"] as? String)
            ?? "Notification"
        let body = (userInfo["body"] as? String)
            ?? (userInfo["message"] as? String)
            ?? (notificationDict?["body"] as? String)

        guard let body, !body.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            return
        }

        let content = UNMutableNotificationContent()
        content.title = title
        content.body = body
        content.sound = .default
        content.userInfo = userInfo

        let requestId = (userInfo[gcmMessageIDKey] as? String) ?? UUID().uuidString
        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: 0.1, repeats: false)
        let request = UNNotificationRequest(identifier: requestId, content: content, trigger: trigger)
        UNUserNotificationCenter.current().add(request) { error in
            if let error = error {
                debugPrint("Local notification scheduling failed: \(error.localizedDescription)")
            }
        }
    }
}

extension AppDelegate: UNUserNotificationCenterDelegate {

    // Receive displayed notifications when app is in foreground.
    func userNotificationCenter(_ center: UNUserNotificationCenter,
                                willPresent notification: UNNotification,
                                withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void) {
        let userInfo = notification.request.content.userInfo
        debugPrint(userInfo as Any)
        saveNotificationPayload(userInfo)
        Messaging.messaging().appDidReceiveMessage(userInfo)

        NotificationCenter.default.post(
            name: NSNotification.Name(rawValue: StringConstants.KEY_NOTIFIATION),
            object: nil,
            userInfo: userInfo
        )
        completionHandler([.banner, .list, .badge, .sound])
    }

    // Handle notification tap from foreground, background, or closed (terminated) state.
    func userNotificationCenter(_ center: UNUserNotificationCenter,
                                didReceive response: UNNotificationResponse,
                                withCompletionHandler completionHandler: @escaping () -> Void) {
        let userInfo = response.notification.request.content.userInfo
        if let messageID = userInfo[gcmMessageIDKey] {
            debugPrint("Notification tapped Message ID: \(messageID)")
        }
        debugPrint(userInfo as Any)
        saveNotificationPayload(userInfo)
        Messaging.messaging().appDidReceiveMessage(userInfo)
        NotificationCenter.default.post(
            name: NSNotification.Name(rawValue: StringConstants.KEY_NOTIFIATION),
            object: nil,
            userInfo: userInfo
        )
        completionHandler()
    }
}

extension AppDelegate: MessagingDelegate {
    // [START refresh_token]
    func messaging(_ messaging: Messaging, didReceiveRegistrationToken fcmToken: String?) {
        debugPrint("Firebase registration token: \(String(describing: fcmToken))")

        let dataDict: [String: String] = ["token": fcmToken ?? ""]
        NotificationCenter.default.post(name: Notification.Name("FCMToken"), object: nil, userInfo: dataDict)
        if let fcmToken = fcmToken, !fcmToken.isEmpty {
            UserDefaults.standard.set(fcmToken, forKey: StringConstants.KEY_DEVICE_TOKEN)
        }
    }
    // [END refresh_token]
}
