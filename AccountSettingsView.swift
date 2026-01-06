import SwiftUI

// MARK: - Account Settings View
struct AccountSettingsView: View {

    var body: some View {
        NavigationStack {
            ZStack {
                Color.black
                    .ignoresSafeArea()

                VStack(spacing: 16) {

                    // EDIT PROFILE → EditProfileView
                    NavigationLink {
                        EditProfileView()
                    } label: {
                        SettingsRow(
                            icon: "person.fill",
                            title: "Edit Profile",
                            subtitle: "Update your personal information"
                        )
                    }

                    // CHANGE PASSWORD → ChangePasswordView
                    NavigationLink {
                        ChangePasswordView()
                    } label: {
                        SettingsRow(
                            icon: "lock.fill",
                            title: "Change Password",
                            subtitle: "Update your account password"
                        )
                    }

                    // DATA & PRIVACY → DataPrivacyView
                    NavigationLink {
                        DataPrivacyView()
                    } label: {
                        SettingsRow(
                            icon: "shield.fill",
                            title: "Data & Privacy",
                            subtitle: "Manage your data and privacy"
                        )
                    }

                    Spacer()
                }
                .padding()
            }
            .navigationTitle("Account Settings")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

// MARK: - Settings Row
struct SettingsRow: View {

    let icon: String
    let title: String
    let subtitle: String

    var body: some View {
        HStack(spacing: 16) {

            Image(systemName: icon)
                .foregroundColor(.purple)

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .foregroundColor(.white)
                    .fontWeight(.semibold)

                Text(subtitle)
                    .font(.caption)
                    .foregroundColor(.gray)
            }

            Spacer()

            Image(systemName: "chevron.right")
                .foregroundColor(.gray)
        }
        .padding()
        .background(
            Color(red: 28/255, green: 36/255, blue: 48/255)
        )
        .cornerRadius(16)
    }
}

// MARK: - Preview
#Preview {
    AccountSettingsView()
        .preferredColorScheme(.dark)
}
