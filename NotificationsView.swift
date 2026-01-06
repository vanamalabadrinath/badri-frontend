import SwiftUI

// MARK: - Notifications View
struct NotificationsView: View {

    @State private var moodCheckIn = true
    @State private var selfCare = true
    @State private var chatAlerts = true
    @State private var systemNotifications = true

    var body: some View {
        NavigationView {
            ZStack {
                Color.black
                    .ignoresSafeArea()

                VStack(spacing: 16) {

                    NotificationRow(
                        icon: "bell.fill",
                        iconColor: .purple,
                        title: "Mood Check-in Reminders",
                        subtitle: "Daily reminders to log your mood",
                        isOn: $moodCheckIn
                    )

                    NotificationRow(
                        icon: "heart.fill",
                        iconColor: .purple,
                        title: "Self-care Reminders",
                        subtitle: "Gentle nudges for self-care activities",
                        isOn: $selfCare
                    )

                    NotificationRow(
                        icon: "message.fill",
                        iconColor: .purple,
                        title: "Chat Alerts",
                        subtitle: "Notifications for AI chat responses",
                        isOn: $chatAlerts
                    )

                    NotificationRow(
                        icon: "gearshape.fill",
                        iconColor: .purple,
                        title: "System Notifications",
                        subtitle: "Important updates and announcements",
                        isOn: $systemNotifications
                    )

                    Spacer()
                }
                .padding()
            }
            .navigationTitle("Notifications")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

// MARK: - Notification Row Component
struct NotificationRow: View {

    let icon: String
    let iconColor: Color
    let title: String
    let subtitle: String
    @Binding var isOn: Bool

    var body: some View {
        HStack(spacing: 16) {

            // Icon
            Image(systemName: icon)
                .foregroundColor(iconColor)
                .frame(width: 40, height: 40)
                .background(iconColor.opacity(0.15))
                .cornerRadius(12)

            // Text
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .foregroundColor(.white)
                    .fontWeight(.semibold)

                Text(subtitle)
                    .font(.caption)
                    .foregroundColor(.gray)
            }

            Spacer()

            Toggle("", isOn: $isOn)
                .labelsHidden()
                .toggleStyle(SwitchToggleStyle(tint: .purple))
        }
        .padding()
        .background(
            Color(red: 28/255, green: 36/255, blue: 48/255)
        )
        .cornerRadius(16)
    }
}

// MARK: - Preview
struct NotificationsView_Previews: PreviewProvider {
    static var previews: some View {
        NotificationsView()
            .preferredColorScheme(.dark)
    }
}
//
//  NotificationsView.swift
//  MindCare
//
//  Created by SAIL on 30/12/25.
//

