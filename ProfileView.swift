import SwiftUI

struct ProfileView: View {

    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()

                VStack(spacing: 20) {

                    // Avatar
                    Circle()
                        .fill(Color.purple)
                        .frame(width: 80)
                        .frame(height: 80)
                        .overlay(
                            Text("A")
                                .font(.title)
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                        )

                    Text("Alex Johnson")
                        .font(.title3)
                        .foregroundColor(.white)

                    Text("alex@example.com")
                        .font(.subheadline)
                        .foregroundColor(.gray)

                    VStack(spacing: 12) {

                        // Account Settings → AccountSettingsView
                        NavigationLink {
                            AccountSettingsView()
                        } label: {
                            ProfileRow(
                                icon: "person",
                                title: "Account Settings"
                            )
                        }

                        // Notifications → NotificationView
                        NavigationLink {
                            NotificationsView()
                        } label: {
                            ProfileRow(
                                icon: "bell",
                                title: "Notifications"
                            )
                        }

                        // Appearance → AppearanceView
                        NavigationLink {
                            AppearanceView()
                        } label: {
                            ProfileRow(
                                icon: "moon",
                                title: "Appearance"
                            )
                        }

                        // Log Out → LoginView
                        NavigationLink {
                            LoginView()
                        } label: {
                            ProfileRow(
                                icon: "arrow.backward.square",
                                title: "Log Out",
                                isDestructive: true
                            )
                        }
                    }
                    .padding(.top)
                }
                .padding()
            }
            .navigationTitle("Profile")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

// MARK: - Profile Row
struct ProfileRow: View {

    let icon: String
    let title: String
    var isDestructive: Bool = false

    var body: some View {
        HStack {
            Image(systemName: icon)
                .foregroundColor(isDestructive ? .red : .white)

            Text(title)
                .foregroundColor(isDestructive ? .red : .white)

            Spacer()
        }
        .padding()
        .background(Color(red: 28/255, green: 36/255, blue: 48/255))
        .cornerRadius(14)
    }
}

#Preview {
    ProfileView()
        .preferredColorScheme(.dark)
}
