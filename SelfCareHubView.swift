import SwiftUI

// MARK: - Main View
struct SelfCareHubView: View {

    var body: some View {
        NavigationStack {
            ZStack {
                LinearGradient(
                    colors: [
                        Color(red: 10/255, green: 18/255, blue: 35/255),
                        Color(red: 14/255, green: 28/255, blue: 55/255)
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()

                ScrollView {
                    VStack(alignment: .leading, spacing: 24) {

                        // Header
                        Text("Activities for You")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .foregroundColor(.white)

                        // Guided Meditation
                        NavigationLink {
                            GuidedMeditationView()
                        } label: {
                            ActivityCard(
                                icon: "clock",
                                title: "Guided Meditation",
                                subtitle: "Reduce stress with calming meditation sessions",
                                duration: "5-20 min",
                                gradient: [.teal, .cyan]
                            )
                        }

                        // Breathing Exercise
                        NavigationLink {
                            BreathingExerciseView()
                        } label: {
                            ActivityCard(
                                icon: "heart",
                                title: "Breathing Exercise",
                                subtitle: "Simple techniques to calm your mind and body",
                                duration: nil,
                                gradient: [.pink, .red]
                            )
                        }

                        // Journaling
                        NavigationLink {
                            JournalingView()
                        } label: {
                            ActivityCard(
                                icon: "book.closed",
                                title: "Journaling",
                                subtitle: "Express your thoughts and feelings through writing",
                                duration: nil,
                                gradient: [.purple, .blue]
                            )
                        }

                        // Gratitude Practice
                        NavigationLink {
                            GratitudePracticeView()
                        } label: {
                            ActivityCard(
                                icon: "face.smiling",
                                title: "Gratitude Practice",
                                subtitle: "Focus on the positive aspects of your life",
                                duration: nil,
                                gradient: [.orange, .yellow]
                            )
                        }
                    }
                    .padding()
                }
            }
            .navigationTitle("Self-Care Hub")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

// MARK: - Activity Card (NO Button inside)
struct ActivityCard: View {

    let icon: String
    let title: String
    let subtitle: String
    let duration: String?
    let gradient: [Color]

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {

            HStack {
                Image(systemName: icon)
                    .font(.title2)
                    .foregroundColor(.white)
                    .padding()
                    .background(Color.white.opacity(0.2))
                    .clipShape(RoundedRectangle(cornerRadius: 12))

                Spacer()

                if let duration = duration {
                    Text(duration)
                        .font(.caption)
                        .foregroundColor(.white.opacity(0.8))
                }
            }

            Text(title)
                .font(.title3)
                .fontWeight(.bold)
                .foregroundColor(.white)

            Text(subtitle)
                .font(.subheadline)
                .foregroundColor(.white.opacity(0.85))

            Text("Start")
                .fontWeight(.semibold)
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.white.opacity(0.2))
                .clipShape(Capsule())
        }
        .padding()
        .background(
            LinearGradient(
                colors: gradient,
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
        .clipShape(RoundedRectangle(cornerRadius: 24))
    }
}

// MARK: - Preview
#Preview {
    SelfCareHubView()
        .preferredColorScheme(.dark)
}
