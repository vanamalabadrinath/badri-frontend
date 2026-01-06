import SwiftUI

struct MindCareWelcomeView: View {

    var body: some View {
        NavigationStack {
            ZStack {

                // MARK: - Background Gradient
                LinearGradient(
                    colors: [
                        Color(red: 8/255, green: 12/255, blue: 25/255),
                        Color(red: 92/255, green: 44/255, blue: 138/255),
                        Color(red: 12/255, green: 10/255, blue: 28/255)
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()

                VStack(spacing: 18) {

                    Spacer()

                    // MARK: - Logo
                    Image(systemName: "brain.head.profile")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 64)
                        .frame(height: 64) // ✅ SAFE
                        .foregroundColor(.white.opacity(0.9))
                        .shadow(color: .white.opacity(0.3), radius: 12)

                    // MARK: - App Name
                    Text("MindCare")
                        .font(.system(size: 30, weight: .bold))
                        .foregroundColor(.white)

                    // MARK: - AI Label
                    Text("AI")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(.white.opacity(0.6))

                    // MARK: - Subtitle
                    Text("Your personal mental wellness\ncompanion")
                        .font(.system(size: 16))
                        .foregroundColor(.white.opacity(0.75))
                        .multilineTextAlignment(.center)
                        .padding(.top, 6)

                    Spacer()

                    // ✅ NAVIGATION TO TrackMoodView
                    NavigationLink {
                        TrackMoodView()
                    } label: {
                        Text("Get Started")
                            .font(.system(size: 17, weight: .semibold))
                            .foregroundColor(.white)
                            .frame(width: 200)
                            .frame(height: 50) // ✅ SAFE
                            .background(Color.black)
                            .clipShape(Capsule())
                            .shadow(radius: 10)
                    }

                    Spacer(minLength: 40)
                }
                .padding()
            }
        }
    }
}

#Preview {
    MindCareWelcomeView()
        .preferredColorScheme(.dark)
}
