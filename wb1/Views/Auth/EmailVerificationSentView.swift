//
//  EmailVerificationSentView.swift
//  wb1
//
//  Created by Santiago Donadio on 11/28/25.
//

import SwiftUI

struct EmailVerificationSentView: View {
    var email: String
    
    var body: some View {
        VStack(spacing: 20) {
            Text("Verify Your Email")
                .font(.title).bold()
            
            Text("We sent a confirmation email to:")
            Text(email)
                .font(.headline)
            
            Button("Resend Verification Email") {
                // Later → call AWS Lambda to resend
            }
            .buttonStyle(.bordered)
            
            Button("Change Email") {
                // Later → UI for changing email
            }
            .buttonStyle(.bordered)
            
            Spacer()
        }
        .padding()
    }
}

#Preview {
    EmailVerificationSentView(email: "example@example.com")
}

