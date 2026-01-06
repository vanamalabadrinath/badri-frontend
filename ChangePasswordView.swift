import SwiftUI

// MARK: - Change Password Screen
struct ChangePasswordView: View {

    @State private var currentPassword = ""
    @State private var newPassword = ""
    @State private var confirmPassword = ""

    @State private var showCurrent = false
    @State private var showNew = false
    @State private var showConfirm = false

    var body: some View {
        NavigationView {
            ZStack {
                Color.black
                    .ignoresSafeArea()

                VStack(spacing: 24) {

                    PasswordInput(
                        title: "Current Password",
                        text: $currentPassword,
                        show: $showCurrent
                    )

                    PasswordInput(
                        title: "New Password",
                        text: $newPassword,
                        show: $showNew
                    )

                    PasswordInput(
                        title: "Confirm New Password",
                        text: $confirmPassword,
                        show: $showConfirm
                    )

                    Button(action: updatePassword) {
                        Text("Update Password")
                            .fontWeight(.semibold)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(
                                LinearGradient(
                                    colors: [.purple, .blue],
                                    startPoint: .leading,
                                    endPoint: .trailing
                                )
                            )
                            .cornerRadius(18)
                            .shadow(color: .purple.opacity(0.6), radius: 10)
                    }

                    Spacer()
                }
                .padding()
            }
            .navigationTitle("Change Password")
            .navigationBarTitleDisplayMode(.inline)
        }
    }

    // MARK: - Logic
    private func updatePassword() {
        if currentPassword.isEmpty || newPassword.isEmpty {
            print("Fields cannot be empty")
            return
        }

        if newPassword != confirmPassword {
            print("Passwords do not match")
            return
        }

        print("Password updated successfully")
    }
}

// MARK: - Password Input Field
struct PasswordInput: View {

    let title: String
    @Binding var text: String
    @Binding var show: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .foregroundColor(.gray)

            HStack {
                if show {
                    TextField("", text: $text)
                        .foregroundColor(.white)
                } else {
                    SecureField("", text: $text)
                        .foregroundColor(.white)
                }

                Button {
                    show.toggle()
                } label: {
                    Image(systemName: show ? "eye.slash" : "eye")
                        .foregroundColor(.gray)
                }
            }
            .padding()
            .background(Color(red: 28/255, green: 36/255, blue: 48/255))
            .cornerRadius(14)
        }
    }
}

// MARK: - Preview
struct ChangePasswordView_Previews: PreviewProvider {
    static var previews: some View {
        ChangePasswordView()
            .preferredColorScheme(.dark)
    }
}
