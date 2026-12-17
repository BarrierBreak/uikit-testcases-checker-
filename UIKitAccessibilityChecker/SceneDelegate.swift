//
//  SceneDelegate.swift
//  UIKitAccessibilityChecker
//
//  Created by Meet Pokar on 31/07/26.
//

import UIKit
import A11yInspect_Accessibility_Framework   // app
import A11yInspectTestCases                 // tests

class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?
    private var floatingButton: A11yInspect_Accessibility_Framework.AccessibilityFloatingButton?



//    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
//        // Use this method to optionally configure and attach the UIWindow `window` to the provided UIWindowScene `scene`.
//        // If using a storyboard, the `window` property will automatically be initialized and attached to the scene.
//        // This delegate does not imply the connecting scene or session are new (see `application:configurationForConnectingSceneSession` instead).
//        guard let _ = (scene as? UIWindowScene) else { return }
//
//        // Headless accessibility scan of every example screen. Triggered by the UI test
//        // (and available manually via a scheme launch argument) — see UIKitA11yScanRunner.
//       // UIKitTestCasesScan.runIfRequested()
//
//        // ✅ Database setup
//        let db = A11yInspect_Accessibility_Framework.AccessibilityDatabase.shared
//        db.createDatabase()
//        db.createTable()
//        db.insertDummyData()
//
//        // ✅ XCTest scan: a UI test (BloomAppUITests) launched the app with --a11y-scan. The
//        //    framework scans the screens in BloomAppScan and reports back to the test; the
//        //    floating button is not added over it.
//        UIKitTestCasesScan.runIfRequested()
//        return
//
//        // ✅ Auth implementation
//        do {
//            try A11yInspect_Accessibility_Framework.FrameworkAuth.shared.authenticate(
//                apiKey: "ak_QbqG59RwZ3AFrjgeKqK0x0LhEs3kBWN8c5nlQuFJ_5Q"
//                //"ak_CmrV-wPCkXd4ENZmNAeGAnNyu33fVwIoc-lFbA6JrvM"
//            )
//        } catch {
//            print("Framework authentication failed:", error)
//        }
//
//        // ✅ Add Floating Button AFTER UI is ready
//        DispatchQueue.main.async {
//
//            guard let rootView = self.window?.rootViewController?.view else { return }
//
//            self.floatingButton = AccessibilityFloatingButton(
//                rootViewProvider: { rootView },
//                rootViewControllerProvider: { self.window?.rootViewController }
//            )
//
//            if let floatingButton = self.floatingButton {
//
//                // ✅ IMPORTANT: Set frame so it is visible
//                floatingButton.frame = CGRect(
//                    x: UIScreen.main.bounds.width - 80,
//                    y: UIScreen.main.bounds.height - 150,
//                    width: 60,
//                    height: 60
//                )
//
//                rootView.addSubview(floatingButton)
//                rootView.bringSubviewToFront(floatingButton)
//
//                // Debug (optional)
//                // floatingButton.backgroundColor = .red
//            }
//        }
//
//
//    }
    
    func scene(
        _ scene: UIScene,
        willConnectTo session: UISceneSession,
        options connectionOptions: UIScene.ConnectionOptions
    ) {

        guard let _ = scene as? UIWindowScene else { return }

        // Database setup
        let db = A11yInspect_Accessibility_Framework.AccessibilityDatabase.shared
        db.createDatabase()
        db.createTable()
        db.insertDummyData()

        // Framework authentication — before any scan. Each framework keeps its own auth
        // state, so both are authenticated with the same key.
        let apiKey = "ak_QGxyWXkXXqOYsJpR0cokNfY-mtcjJuBtGCRRqD6oacI"
        do {
            try A11yInspect_Accessibility_Framework.FrameworkAuth.shared.authenticate(apiKey: apiKey)
        } catch {
            print("A11yInspect_Accessibility_Framework authentication failed: \(error)")
        }
        // Separate from the one above: a key that framework rejects must not stop this one,
        // which runs the scans, from being authenticated.
        do {
            try A11yInspectTestCases.FrameworkAuth.shared.authenticate(apiKey: apiKey)
        } catch {
            print("A11yInspectTestCases authentication failed: \(error)")
        }

        // Run automated accessibility scan when requested; no floating button over a scan.
        if A11yInspectTestCases.A11yInspectScan.isScanRequested {
            UIKitTestCasesScan.runIfRequested()
            return
        }

        // Add floating button after UI is ready
        DispatchQueue.main.async { [weak self] in

            guard let self = self,
                  let rootView = self.window?.rootViewController?.view
            else {
                return
            }

            self.floatingButton = AccessibilityFloatingButton(
                rootViewProvider: { rootView },
                rootViewControllerProvider: { self.window?.rootViewController }
            )

            guard let floatingButton = self.floatingButton else { return }

            floatingButton.frame = CGRect(
                x: UIScreen.main.bounds.width - 80,
                y: UIScreen.main.bounds.height - 150,
                width: 60,
                height: 60
            )

            rootView.addSubview(floatingButton)
            rootView.bringSubviewToFront(floatingButton)
        }
    }

    func sceneDidDisconnect(_ scene: UIScene) {
        // Called as the scene is being released by the system.
        // This occurs shortly after the scene enters the background, or when its session is discarded.
        // Release any resources associated with this scene that can be re-created the next time the scene connects.
        // The scene may re-connect later, as its session was not necessarily discarded (see `application:didDiscardSceneSessions` instead).
    }

    func sceneDidBecomeActive(_ scene: UIScene) {
        // Called when the scene has moved from an inactive state to an active state.
        // Use this method to restart any tasks that were paused (or not yet started) when the scene was inactive.
    }

    func sceneWillResignActive(_ scene: UIScene) {
        // Called when the scene will move from an active state to an inactive state.
        // This may occur due to temporary interruptions (ex. an incoming phone call).
    }

    func sceneWillEnterForeground(_ scene: UIScene) {
        // Called as the scene transitions from the background to the foreground.
        // Use this method to undo the changes made on entering the background.
    }

    func sceneDidEnterBackground(_ scene: UIScene) {
        // Called as the scene transitions from the foreground to the background.
        // Use this method to save data, release shared resources, and store enough scene-specific state information
        // to restore the scene back to its current state.
    }


}

