//
//  CreateAccountView.swift
//  wb1
//
//  Created by Santiago Donadio on 11/28/25.
//

import SwiftUI

struct CreateAccountView: View {
    @State private var displayName = ""
    @State private var email = ""
    @State private var password = ""
    @State private var confirmPassword = ""
    @State private var errorMessage = ""
    @State private var showVerificationScreen = false

    var body: some View {
        VStack(spacing: 20) {
            
            Text("Create Account")
                .font(.largeTitle).bold()
            
            // Display Name
            TextField("Display Name", text: $displayName)
                .textInputAutocapitalization(.words)
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(10)
            
            // Email
            TextField("Email", text: $email)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(10)
            
            // Password
            SecureField("Password", text: $password)
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(10)
            
            // Confirm Password
            SecureField("Confirm Password", text: $confirmPassword)
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(10)
            
            // Error message
            if !errorMessage.isEmpty {
                Text(errorMessage)
                    .foregroundColor(.red)
            }
            
            Button("Create Account") {
                if displayName.isEmpty || email.isEmpty || password.isEmpty || confirmPassword.isEmpty {
                    errorMessage = "Please fill out all fields."
                } else if password != confirmPassword {
                    errorMessage = "Passwords do not match."
                } else {
                    errorMessage = ""
                    showVerificationScreen = true
                }
            }
            .buttonStyle(.borderedProminent)
            .padding(.top)
            
            Spacer()
        }
        .padding()
        // Show popup after account creation
        .sheet(isPresented: $showVerificationScreen) {
            EmailVerificationSentView(email: email)
        }
    }
}

#Preview {
    CreateAccountView()
}
