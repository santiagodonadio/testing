//
//  AddWhiteboardView.swift
//  wb1
//
//  Created by Santiago Donadio on 11/28/25.
//

import SwiftUI

struct AddWhiteboardView: View {
    
    @Environment(\.dismiss) var dismiss
    
    // Whiteboard fields
    @State private var boardName: String = ""
    @State private var isShared: Bool = false
    
    // MARK: - Notification States
    @State private var dailyReminderEnabled = false
    @State private var dailyReminderTime = Date()
    
    @State private var intervalReminderEnabled = false
    @State private var intervalHours: Int = 4
    
    let intervalOptions = [1, 2, 3, 4, 6, 8, 12, 24]
    
    @State private var isCreating = false
    
    var body: some View {
        NavigationStack {
            Form {
                
                // MARK: - Whiteboard Info
                Section("Whiteboard Info") {
                    TextField("Whiteboard Name", text: $boardName)
                    Toggle("Shared Whiteboard", isOn: $isShared)
                }
                
                // MARK: - Notification Options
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
                    
                    // PREMIUM TRIGGERS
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
            .navigationTitle("New Whiteboard")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                
                ToolbarItem(placement: .confirmationAction) {
                    Button {
                        Task { await handleCreate() }
                    } label: {
                        if isCreating {
                            ProgressView()
                        } else {
                            Text("Create")
                        }
                    }
                    .disabled(boardName.isEmpty || isCreating)
                }
            }
        }
    }
    
    // MARK: - Create new board (AWS connected)
    private func handleCreate() async {
        guard !boardName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else { return }
        
        isCreating = true
        
        do {
            let createdBoard = try await WhiteboardService.shared.createWhiteboard(
                name: boardName,
                isShared: isShared
            )
            
            print("✅ Successfully created board:", createdBoard.boardId)
            
            await MainActor.run {
                dismiss()
            }
            
        } catch {
            print("❌ Failed to create whiteboard:", error)
        }
        
        isCreating = false
    }
}

#Preview {
    AddWhiteboardView()
}
