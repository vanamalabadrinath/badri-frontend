import SwiftUI

struct TrackMoodView: View {

    var body: some View {
        NavigationStack {
            ZStack {
                Color.black
                    .ignoresSafeArea()

                VStack(spacing: 20) {

                    Spacer()

                    Text("Track Your Mood")
                        .font(.system(size: 28, weight: .bold))
                        .foregroundColor(.white)

                    Text("Log how you're feeling and track your emotional patterns over time")
                        .font(.system(size: 15))
                        .foregroundColor(.white.opacity(0.7))
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 32)

                    Spacer()

                    // NEXT → AI POWERED SUPPORT
                    NavigationLink {
                        AIPoweredSupportView()   // ✅ uses your existing slide
                    } label: {
                        Text("Next")
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundColor(.white)
                            .frame(width: 120)
                            .frame(height: 44)
                            .background(Color.purple)
                            .clipShape(Capsule())
                    }

                    Spacer(minLength: 40)
                }
                .padding()
            }
        }
    }
}

#Preview {
    TrackMoodView()
        .preferredColorScheme(.dark)
}
