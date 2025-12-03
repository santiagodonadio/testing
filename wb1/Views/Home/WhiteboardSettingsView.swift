//
//  WhiteboardSettingsView.swift
//  wb1
//
//  Created by Santiago Donadio on 11/28/25.
//

import SwiftUI

struct WhiteboardSettingsView: View {
    let board: Whiteboard
    
    @Environment(\.dismiss) var dismiss
    
    @State private var newName = ""
    @State private var users: [String] = ["You", "Mom", "Dad"]  // TEMP placeholder
    @State private var showRenameField = false
    
    // MARK: - Reminder States
    @State private var dailyReminderEnabled = false
    @State private var dailyReminderTime = Date()
    
    @State private var intervalReminderEnabled = false
    @State private var intervalHours: Int = 4  // default 4 hour interval
    
    var intervalOptions = [1, 2, 3, 4, 6, 8, 12, 24]
    
    var body: some View {
        NavigationStack {
            Form {
                
                // MARK: - Rename section
                Section("Whiteboard Name") {
                    if showRenameField {
                        TextField("New name", text: $newName)
                        
                        Button("Save Name") {
                            // TODO: backend rename
                            dismiss()
                        }
                        .disabled(newName.isEmpty)
                    } else {
                        Button("Rename Whiteboard") {
                            showRenameField = true
                        }
                    }
                }
                
                // MARK: - Users section
                Section("Users") {
                    ForEach(users, id: \.self) { user in
                        HStack {
                            Text(user)
                            Spacer()
                            Menu("Permissions") {
                                Button("View Only") { }
                                Button("View + Write") { }
                                Button("Admin") { }
                            }
                        }
                    }
                    
                    Button("Add User") { }
                    
                }
                
                // MARK: - Notifications
                Section("Notifications") {
                    
                    // DAILY REMINDER
                    Toggle("Daily Reminder", isOn: $dailyReminderEnabled)
                    
                    if dailyReminderEnabled {
                        DatePicker(
                            "Time",
                            selection: $dailyReminderTime,
                            displayedComponents: .hourAndMinute
                        )
                    }
                    
                    // INTERVAL REMINDER
                    Toggle("Repeat Every X Hours", isOn: $intervalReminderEnabled)
                    
                    if intervalReminderEnabled {
                        Picker("Interval", selection: $intervalHours) {
                            ForEach(intervalOptions, id: \.self) { hour in
                                Text("Every \(hour) hour\(hour == 1 ? "" : "s")")
                            }
                        }
                    }
                    
                    // LOCATION (Premium)
                    Section {
                        HStack {
                            Text("Geofence Trigger")
                            Spacer()
                            Text("Premium")
                                .foregroundColor(.gray)
                        }
                        .disabled(true)
                        
                        HStack {
                            Text("WiFi Trigger")
                            Spacer()
                            Text("Premium")
                                .foregroundColor(.gray)
                        }
                        .disabled(true)
                    }
                }
                
                // MARK: - Dangerous actions
                Section {
                    Button("Delete Whiteboard", role: .destructive) { }
                }
            }
            .navigationTitle("Settings")
            .toolbar {
                Button("Done") { dismiss() }
            }
        }
    }
}

#Preview {
    WhiteboardSettingsView(
        board: Whiteboard(
            boardId: "test_board",
            name: "Example",
            shared: true
        )
    )
}

