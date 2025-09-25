//
//  SampleSwiftUIApp.swift
//  SampleSwiftUI
//
//  Created by Arjun Nagda on 24/09/25.
//

import SwiftUI
import FirebaseCore

class AppDelegate: NSObject, UIApplicationDelegate {
  func application(_ application: UIApplication,
                   didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey : Any]? = nil) -> Bool {
    FirebaseApp.configure()

    return true
  }
}

@main
struct SampleSwiftUIApp: App {
    // register app delegate for Firebase setup
     @UIApplicationDelegateAdaptor(AppDelegate.self) var delegate
    @StateObject private var appData = AppData()


    var body: some Scene {
        WindowGroup {
            ContentView().environmentObject(appData)
        }
    }
}
