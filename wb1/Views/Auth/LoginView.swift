//
//  LoginView.swift
//  wb1
//
//  Created by Santiago Donadio on 11/28/25.
//

import SwiftUI

struct LoginView: View {
    @EnvironmentObject var login: LoginManager   // ← use global login manager
    
    @State private var email = ""
    @State private var password = ""
    @State private var errorMessage = ""
    
    var body: some View {
        VStack(spacing: 20) {
            
            Text("Whiteboard")
                .font(.largeTitle).bold()
                .padding(.top, 40)
            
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
            
            // Error message
            if !errorMessage.isEmpty {
                Text(errorMessage)
                    .foregroundColor(.red)
            }
            
            // Login button
            Button("Login") {
                if email.isEmpty || password.isEmpty {
                    errorMessage = "Please fill out all fields."
                } else {
                    errorMessage = ""
                    
                    // ⬇️ LOGIN SUCCESS — save token + go to Home
                    login.login()
                }
            }
            .buttonStyle(.borderedProminent)
            .padding(.top)
            
            NavigationLink("Forgot Password?", destination: ForgotPasswordView())
                .padding(.top, 4)
            
            HStack {
                Text("Don't have an account?")
                NavigationLink("Create Account", destination: CreateAccountView())
            }
            .padding(.top)
            
            Spacer()
        }
        .padding()
    }
}
