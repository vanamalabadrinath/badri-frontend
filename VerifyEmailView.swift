import SwiftUI

struct VerifyEmailView: View {

    @State private var code = ["", "", "", ""]

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack(spacing: 24) {
                Spacer()

                Text("Verify Your Email")
                    .font(.system(size: 28, weight: .bold))
                    .foregroundColor(.white)

                Text("Enter the 4-digit code we sent to your email")
                    .font(.system(size: 15))
                    .foregroundColor(.white.opacity(0.7))
                    .multilineTextAlignment(.center)

                // OTP Fields
                HStack(spacing: 14) {
                    ForEach(0..<4, id: \.self) { index in
                        TextField("", text: $code[index])
                            .multilineTextAlignment(.center)
                            .keyboardType(.numberPad)
                            .foregroundColor(.white)
                            .frame(width: 55)
                            .frame(height: 55)        // ✅ split frame
                            .background(Color.white.opacity(0.12))
                            .cornerRadius(12)
                    }
                }

                // ✅ FIXED BUTTON
                Button(action: {
                    print("Verify OTP")
                }) {
                    Text("Verify")
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 48)           // ✅ split frame
                        .background(Color.purple)
                        .clipShape(Capsule())
                }

                HStack {
                    Text("Didn't receive a code?")
                        .foregroundColor(.white.opacity(0.6))
                    Button("Resend Code") {
                        print("Resend code")
                    }
                    .foregroundColor(.purple)
                }

                Spacer()
            }
            .padding()
        }
    }
}

#Preview {
    VerifyEmailView()
        .preferredColorScheme(.dark)
}
//
//  VerifyEmailView.swift
//  MindCare
//
//  Created by SAIL on 30/12/25.
//

