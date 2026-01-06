import SwiftUI

struct ForgotPasswordView: View {

    @State private var email = ""

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack(spacing: 20) {
                Spacer()

                Text("Forgot Password?")
                    .font(.system(size: 28, weight: .bold))
                    .foregroundColor(.white)

                Text("Enter your email to reset your password")
                    .font(.system(size: 15))
                    .foregroundColor(.white.opacity(0.7))

                VStack(alignment: .leading, spacing: 6) {
                    Text("Email")
                        .foregroundColor(.white.opacity(0.7))

                    TextField("your@email.com", text: $email)
                        .keyboardType(.emailAddress)
                        .padding()
                        .background(Color.white.opacity(0.12))
                        .cornerRadius(14)
                        .foregroundColor(.white)
                }
                .padding(.top, 10)

                // ✅ FIXED BUTTON
                Button(action: {
                    print("Send reset link")
                }) {
                    Text("Send Reset Link")
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 48)   // ✅ split frame
                        .background(Color.purple)
                        .clipShape(Capsule())
                }
                .padding(.top, 10)

                Button(action: {
                    print("Back to login")
                }) {
                    Text("Back to Login")
                        .foregroundColor(.purple)
                }
                .padding(.top, 10)

                Spacer()
            }
            .padding()
        }
    }
}

#Preview {
    ForgotPasswordView()
        .preferredColorScheme(.dark)
}
