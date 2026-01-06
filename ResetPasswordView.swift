import SwiftUI

struct ResetPasswordView: View {

    @State private var newPassword = ""
    @State private var confirmPassword = ""

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack(spacing: 20) {
                Spacer()

                Text("Reset Password")
                    .font(.system(size: 28, weight: .bold))
                    .foregroundColor(.white)

                Text("Create a new password for your account")
                    .font(.system(size: 15))
                    .foregroundColor(.white.opacity(0.7))

                secureField(title: "New Password", text: $newPassword)
                secureField(title: "Confirm Password", text: $confirmPassword)

                // ✅ FIXED BUTTON
                Button(action: {
                    print("Password reset")
                }) {
                    Text("Reset Password")
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 48)   // ✅ split frame
                        .background(Color.purple)
                        .clipShape(Capsule())
                }
                .padding(.top, 10)

                Spacer()
            }
            .padding()
        }
    }

    // MARK: - Secure Field
    func secureField(title: String, text: Binding<String>) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .foregroundColor(.white.opacity(0.7))

            SecureField("••••••••", text: text)
                .padding()
                .background(Color.white.opacity(0.12))
                .cornerRadius(14)
                .foregroundColor(.white)
        }
    }
}

#Preview {
    ResetPasswordView()
        .preferredColorScheme(.dark)
}
