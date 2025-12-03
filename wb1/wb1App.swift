//
//  wb1App.swift
//  wb1
//
//  Created by Santiago Donadio on 11/28/25.
//

import SwiftUI

@main
struct wb1App: App {
    @StateObject var loginManager = LoginManager()

    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(loginManager)
        }
    }
}
