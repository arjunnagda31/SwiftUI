//
//  ContentView.swift
//  SampleSwiftUI
//
//  Created by Arjun Nagda on 24/09/25.
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject private var appData: AppData

    var body: some View {
        if appData.currentRoot == .login {
            LoginView()
        } else if appData.currentRoot == .home {
            HomeView()
        }
    }
}

enum AppRoot {
    case login
    case home
}

class AppData: ObservableObject {
    @Published var currentRoot: AppRoot = .home
}


