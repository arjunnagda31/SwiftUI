//
//  HomeView.swift
//  SampleSwiftUI
//
//  Created by Arjun Nagda on 24/09/25.
//

import SwiftUI

struct HomeView : View{
    @EnvironmentObject var appData : AppData
    var body: some View {
          NavigationStack {
              VStack{
                  Text("Welcome to my App!")
              }
              .navigationTitle("Home").navigationBarTitleDisplayMode(.inline) // Sets the title of the navigation bar
                  .toolbar { // Adds items to the toolbar (navigation bar)
                      ToolbarItem(placement: .navigationBarTrailing) { // Places the item on the trailing (right) side
                          Button {
                              // Action to perform when the button is tapped
                              print("Settings button tapped!")
                              appData.currentRoot = .login
                          } label: {
                              Image(systemName: "pause") // Uses a system icon for the button
                          }
                      }
                  }
          }
      }
    }
