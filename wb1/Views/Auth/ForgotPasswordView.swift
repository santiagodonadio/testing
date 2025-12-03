//
//  ForgotPasswordView.swift
//  wb1
//
//  Created by Santiago Donadio on 11/28/25.
//

import SwiftUI

struct ForgotPasswordView: View {
    @State private var email = ""
    @State private var errorMessage = ""
    @State private var sent = false
    
    var body: some View {
        VStack(spacing: 20) {
            
            Text("Reset Password")
                .font(.largeTitle).bold()
            
            TextField("Enter your email", text: $email)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(10)
            
            if !errorMessage.isEmpty {
                Text(errorMessage)
                    .foregroundColor(.red)
            }
            
            Button("Send Reset Link") {
                if email.isEmpty {
                    errorMessage = "Email required."
                } else {
                    errorMessage = ""
                    sent = true
                }
            }
            .buttonStyle(.borderedProminent)
            
            if sent {
                Text("Password reset link sent!")
                    .foregroundColor(.green)
            }
            
            Spacer()
        }
        .padding()
    }
}

#Preview {
    ForgotPasswordView()
}
