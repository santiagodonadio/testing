//
//  HomeView.swift
//  wb1
//
//  Created by Santiago Donadio on 11/28/25.
//

import SwiftUI

struct HomeView: View {
    @EnvironmentObject var login: LoginManager
    @StateObject var viewModel = HomeViewModel()

    @State private var selectedBoard: Whiteboard?
    @State private var showingAddSheet = false
    @State private var showingNotifications = false
    @State private var showingSettings = false

    var body: some View {
        NavigationStack(path: $viewModel.path) {
            VStack(spacing: 0) {

                // --------------------------------------------------
                // TOP BAR with centered "Whiteboard"
                // --------------------------------------------------
                ZStack {
                    // LEFT + RIGHT BUTTONS
                    HStack {
                        // LEFT: +
                        Button {
                            showingAddSheet = true
                        } label: {
                            Image(systemName: "plus")
                                .font(.title3)
                                .foregroundColor(.primary)   // dynamic
                                .padding(8)
                        }

                        Spacer()

                        // RIGHT: Notifications
                        Button {
                            showingNotifications = true
                        } label: {
                            Image(systemName: "bell")
                                .font(.title3)
                                .foregroundColor(.primary)
                                .padding(8)
                        }
                        .padding(.trailing, 4)

                        // RIGHT: Settings
                        Button {
                            showingSettings = true
                        } label: {
                            Image(systemName: "gearshape")
                                .font(.title3)
                                .foregroundColor(.primary)
                                .padding(8)
                        }
                    }

                    // CENTER TITLE
                    Text("Whiteboard")
                        .font(.headline)
                        .foregroundColor(.primary)  // dynamic color
                }
                .padding(.horizontal)
                .padding(.top, 10)
                .padding(.bottom, 4)

                // --------------------------------------------------
                // WHITEBOARD LIST
                // --------------------------------------------------
                List {
                    Section("Your Whiteboards") {
                        ForEach(viewModel.singleBoards) { board in
                            NavigationLink(value: board) {
                                Text(board.name)
                            }
                        }
                    }

                    Section("Shared With You") {
                        ForEach(viewModel.sharedBoards) { board in
                            NavigationLink(value: board) {
                                Text(board.name)
                            }
                        }
                    }
                }
                .listStyle(.insetGrouped)
            }

            .navigationBarBackButtonHidden(true)
            .navigationBarHidden(true)

            // --------------------------------------------------
            // NAVIGATION DESTINATION
            // --------------------------------------------------
            .navigationDestination(for: Whiteboard.self) { board in
                WhiteboardView(board: board)
            }
        }

        // --------------------------------------------------
        // SHEETS
        // --------------------------------------------------
        .sheet(isPresented: $showingAddSheet) {
            AddWhiteboardView()
        }
        .sheet(isPresented: $showingNotifications) {
            NotificationsView()
        }
        .sheet(isPresented: $showingSettings) {
            SettingsView()
        }
    }
}
