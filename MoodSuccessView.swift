import SwiftUI

struct MoodSuccessView: View {

    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()

                VStack(spacing: 24) {
                    Spacer()

                    Image(systemName: "checkmark.circle")
                        .font(.system(size: 70))
                        .foregroundColor(.green)

                    Text("Mood Logged!")
                        .font(.system(size: 26, weight: .bold))
                        .foregroundColor(.white)

                    Text("Thank you for checking in. Your entry has been saved.")
                        .font(.system(size: 14))
                        .foregroundColor(.white.opacity(0.7))
                        .multilineTextAlignment(.center)

                    HStack(spacing: 12) {

                        // VIEW INSIGHTS → INSIGHTSVIEW
                        NavigationLink {
                            InsightsView()     // ✅ your existing view
                        } label: {
                            Text("View Insights")
                                .frame(maxWidth: .infinity)
                                .frame(height: 44)
                                .background(Color.purple)
                                .foregroundColor(.white)
                                .cornerRadius(12)
                        }

                        // GO HOME → HOMEVIEW
                        NavigationLink {
                            HomeView()         // ✅ your existing view
                        } label: {
                            Text("Go Home")
                                .frame(maxWidth: .infinity)
                                .frame(height: 44)
                                .background(Color.white.opacity(0.15))
                                .foregroundColor(.white)
                                .cornerRadius(12)
                        }
                    }

                    Spacer()
                }
                .padding()
            }
        }
    }
}

#Preview {
    MoodSuccessView()
        .preferredColorScheme(.dark)
}
