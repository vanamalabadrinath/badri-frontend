import SwiftUI

struct MoodSelectionView: View {

    let moods = [
        ("😊", "Happy", Color.orange),
        ("😢", "Sad", Color.blue),
        ("😐", "Neutral", Color.gray),
        ("😌", "Calm", Color.teal)
    ]

    var body: some View {
        NavigationStack {
            ZStack {
                LinearGradient(
                    colors: [
                        Color(red: 15/255, green: 25/255, blue: 45/255),
                        Color(red: 5/255, green: 10/255, blue: 25/255)
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()

                VStack(spacing: 20) {
                    Spacer()

                    Text("How are you feeling today?")
                        .font(.system(size: 26, weight: .bold))
                        .foregroundColor(.white)
                        .multilineTextAlignment(.center)

                    Text("Select the emotion that best describes your mood")
                        .font(.system(size: 14))
                        .foregroundColor(.white.opacity(0.7))
                        .multilineTextAlignment(.center)

                    LazyVGrid(
                        columns: [
                            GridItem(.flexible(), spacing: 16),
                            GridItem(.flexible(), spacing: 16)
                        ],
                        spacing: 16
                    ) {
                        ForEach(moods, id: \.1) { mood in
                            // 👉 EMOJI → MOOD INTENSITY
                            NavigationLink {
                                MoodIntensityView()
                            } label: {
                                VStack(spacing: 12) {
                                    Text(mood.0)
                                        .font(.system(size: 40))

                                    Text(mood.1)
                                        .font(.system(size: 14, weight: .semibold))
                                        .padding(.horizontal, 10)
                                        .padding(.vertical, 4)
                                        .background(mood.2.opacity(0.9))
                                        .cornerRadius(6)
                                        .foregroundColor(.black)
                                }
                                .frame(maxWidth: .infinity)
                                .frame(height: 130)
                                .background(Color.white.opacity(0.08))
                                .cornerRadius(18)
                            }
                        }
                    }

                    Text("Your mood check-ins help us understand your wellness journey")
                        .font(.system(size: 12))
                        .foregroundColor(.white.opacity(0.5))
                        .multilineTextAlignment(.center)
                        .padding(.top, 10)

                    Spacer()
                }
                .padding()
            }
        }
    }
}

#Preview {
    MoodSelectionView()
        .preferredColorScheme(.dark)
}
