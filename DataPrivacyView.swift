import SwiftUI

// MARK: - Data & Privacy View
struct DataPrivacyView: View {

    var body: some View {
        NavigationStack {
            ZStack {
                Color.black
                    .ignoresSafeArea()

                VStack(spacing: 16) {

                    // Export Data (not wired yet)
                    PrivacyRow(
                        icon: "arrow.down.circle.fill",
                        iconColor: .blue,
                        title: "Export Data",
                        subtitle: "Download all your data in a portable format"
                    )

                    // CLEAR CHAT HISTORY → ClearChatDemoView
                    NavigationLink {
                        ClearChatDemoView()
                    } label: {
                        PrivacyRow(
                            icon: "trash.fill",
                            iconColor: .purple,
                            title: "Clear Chat History",
                            subtitle: "Delete all conversation history"
                        )
                    }

                    // DATA SHARING SETTINGS → DownloadMyDataView
                    NavigationLink {
                        DownloadMyDataView()
                    } label: {
                        PrivacyRow(
                            icon: "square.and.arrow.up.fill",
                            iconColor: .blue,
                            title: "Data Sharing Settings",
                            subtitle: "Manage how your data is used"
                        )
                    }

                    Spacer()
                }
                .padding()
            }
            .navigationTitle("Data & Privacy")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

// MARK: - Privacy Row Component (NO BUTTON INSIDE)
struct PrivacyRow: View {

    let icon: String
    let iconColor: Color
    let title: String
    let subtitle: String

    var body: some View {
        HStack(spacing: 16) {

            Image(systemName: icon)
                .foregroundColor(iconColor)
                .frame(width: 40)
                .frame(height: 40)
                .background(iconColor.opacity(0.15))
                .cornerRadius(12)

            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .foregroundColor(.white)
                    .fontWeight(.semibold)

                Text(subtitle)
                    .font(.caption)
                    .foregroundColor(.gray)
            }

            Spacer()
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
    DataPrivacyView()
        .preferredColorScheme(.dark)
}
