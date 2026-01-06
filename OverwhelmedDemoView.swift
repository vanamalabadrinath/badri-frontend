import SwiftUI

struct OverwhelmedSupportModal: View {

    let onConnect: () -> Void
    let onCancel: () -> Void

    var body: some View {
        ZStack {

            // Dim background
            Color.black.opacity(0.6)
                .ignoresSafeArea()
                .onTapGesture {
                    onCancel()
                }

            // Modal card
            VStack(spacing: 22) {

                Circle()
                    .fill(
                        LinearGradient(
                            colors: [.purple, .blue],
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 72, height: 72)
                    .overlay(
                        Image(systemName: "heart.fill")
                            .foregroundColor(.white)
                            .font(.title)
                    )

                Text("You seem overwhelmed")
                    .font(.title3)
                    .fontWeight(.semibold)
                    .foregroundColor(.white)

                Text("Would you like to speak with a professional therapist for support?")
                    .font(.subheadline)
                    .foregroundColor(.gray)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)

                Button("Connect Now") {
                    onConnect()
                }
                .foregroundColor(.white)
                .fontWeight(.semibold)

                Button("Not Now") {
                    onCancel()
                }
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.gray.opacity(0.3))
                .cornerRadius(14)
            }
            .padding()
            .frame(maxWidth: 320)
            .background(
                Color(red: 20/255, green: 30/255, blue: 45/255)
            )
            .cornerRadius(24)
            .shadow(radius: 20)
        }
    }
}

#Preview {
    OverwhelmedSupportModal(
        onConnect: {},
        onCancel: {}
    )
    .preferredColorScheme(.dark)
}
