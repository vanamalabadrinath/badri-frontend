import SwiftUI

struct SelfCareActivitiesView: View {

    var body: some View {
        NavigationStack {
            ZStack {
                Color.black
                    .ignoresSafeArea()

                VStack(spacing: 20) {
                    Spacer()

                    Text("Self-Care Activities")
                        .font(.system(size: 28, weight: .bold))
                        .foregroundColor(.white)

                    Text("Discover personalized self-care activities to improve your wellbeing")
                        .font(.system(size: 15))
                        .foregroundColor(.white.opacity(0.7))
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 30)

                    Spacer()

                    // GET STARTED → CREATE ACCOUNT
                    NavigationLink {
                        CreateAccountView()   // ✅ your existing slide
                    } label: {
                        Text("Get Started")
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundColor(.white)
                            .frame(width: 160)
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
    SelfCareActivitiesView()
        .preferredColorScheme(.dark)
}
