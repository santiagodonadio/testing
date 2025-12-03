//
//  SettingsView.swift
//  wb1
//
//  Created by Santiago Donadio on 12/1/25.
//

import SwiftUI

struct SettingsView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    
                    // MARK: - Account Section
                    SettingsSection(title: "Account") {
                        SettingsRow(icon: "person.crop.circle", text: "Profile Picture")
                        SettingsRow(icon: "textformat", text: "Change Display Name")
                        SettingsRow(icon: "person.text.rectangle", text: "Change Username")
                        SettingsRow(icon: "envelope", text: "Change Email")
                        SettingsRow(icon: "key", text: "Change Password")
                    }
                    
                    // MARK: - Whiteboards Section
                    SettingsSection(title: "Whiteboards") {
                        SettingsRow(
                            icon: "archivebox",
                            text: "View Archived Whiteboards",
                            subtitle: "Auto-deleted after 30 days"
                        )
                        SettingsRow(icon: "rectangle.stack.badge.minus", text: "Leave All Whiteboards")
                    }
                    
                    // MARK: - Security Section
                    SettingsSection(title: "Security") {
                        SettingsRow(icon: "trash", text: "Delete Account", color: .red)
                    }
                    
                    // MARK: - Support Section
                    SettingsSection(title: "Support") {
                        SettingsRow(icon: "message", text: "Contact Us")
                    }
                }
                .padding()
            }
            .navigationTitle("Settings")
        }
    }
}

//
// MARK: - REUSABLE COMPONENTS
//

struct SettingsSection<Content: View>: View {
    var title: String
    @ViewBuilder var content: Content
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            
            Text(title)
                .font(.headline)
                .foregroundColor(.secondary)
            
            VStack(spacing: 0) {
                content
            }
            .background(Color(.secondarySystemBackground))
            .cornerRadius(14)
        }
    }
}

struct SettingsRow: View {
    var icon: String
    var text: String
    var subtitle: String? = nil
    var color: Color = .primary
    
    var body: some View {
        HStack(alignment: subtitle == nil ? .center : .top, spacing: 16) {
            
            Image(systemName: icon)
                .font(.system(size: 20))
                .foregroundColor(color)
                .frame(width: 28)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(text)
                    .foregroundColor(color)
                
                if let subtitle = subtitle {
                    Text(subtitle)
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .foregroundColor(.secondary)
                .font(.system(size: 14))
        }
        .padding()
        .background(Color(.systemBackground))
        .contentShape(Rectangle())
    }
}
