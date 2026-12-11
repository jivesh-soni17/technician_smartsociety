//
//  SceneDelegate.swift
//  TechnicianFincasys
//
//  Created for Xcode 27.1 / iOS 27.1 UIScene lifecycle and iPhone Duo compatibility.
//

import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?

    func scene(_ scene: UIScene,
               willConnectTo session: UISceneSession,
               options connectionOptions: UIScene.ConnectionOptions) {
        guard let windowScene = scene as? UIWindowScene else { return }

        if window == nil {
            let storyboard = UIStoryboard(name: "Main", bundle: nil)
            let newWindow = UIWindow(windowScene: windowScene)
            newWindow.rootViewController = storyboard.instantiateInitialViewController()
            self.window = newWindow
            newWindow.makeKeyAndVisible()
        } else if window?.windowScene == nil {
            window?.windowScene = windowScene
            window?.makeKeyAndVisible()
        }
    }

    func sceneDidDisconnect(_ scene: UIScene) {
    }

    func sceneDidBecomeActive(_ scene: UIScene) {
    }

    func sceneWillResignActive(_ scene: UIScene) {
    }

    func sceneWillEnterForeground(_ scene: UIScene) {
    }

    func sceneDidEnterBackground(_ scene: UIScene) {
    }
}
