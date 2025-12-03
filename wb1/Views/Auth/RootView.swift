//
//  RootView.swift
//  wb1
//
//  Created by Santiago Donadio on 12/1/25.
//

import SwiftUI

struct RootView: View {
    @EnvironmentObject var login: LoginManager

    var body: some View {
        NavigationStack {
            if login.isLoggedIn {
                HomeView()
                    .navigationBarBackButtonHidden(true)
            } else {
                LoginView()
            }
        }
    }
}
