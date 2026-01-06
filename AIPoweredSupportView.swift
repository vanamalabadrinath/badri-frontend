import SwiftUI

struct AIPoweredSupportView: View {

    var body: some View {
        NavigationStack {
            ZStack {
                Color.black
                    .ignoresSafeArea()

                VStack(spacing: 20) {
                    Spacer()

                    Text("AI-Powered Support")
                        .font(.system(size: 28, weight: .bold))
                        .foregroundColor(.white)

                    Text("Chat with our AI assistant for emotional support anytime you need it")
                        .font(.system(size: 15))
                        .foregroundColor(.white.opacity(0.7))
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 30)

                    Spacer()

                    // NEXT → SELF CARE ACTIVITIES
                    NavigationLink {
                        SelfCareActivitiesView()   // ✅ your existing slide
                    } label: {
                        Text("Next")
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundColor(.white)
                            .frame(width: 120)
                            .frame(height: 44)          // ✅ SAFE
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
    AIPoweredSupportView()
        .preferredColorScheme(.dark)
}
