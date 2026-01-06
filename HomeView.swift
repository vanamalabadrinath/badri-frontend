import SwiftUI

struct HomeView: View {

    // MARK: - State
    @State private var showOverwhelmedModal = false
    @State private var navigateToTherapist = false

    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()

                ScrollView {
                    VStack(alignment: .leading, spacing: 20) {

                        // MARK: - Header
                        VStack(alignment: .leading, spacing: 6) {
                            Text("Welcome, Alex")
                                .font(.system(size: 28, weight: .bold))
                                .foregroundColor(.white)

                            Text("How are you feeling today?")
                                .font(.system(size: 15))
                                .foregroundColor(.white.opacity(0.7))
                        }

                        // MARK: - Check In
                        NavigationLink {
                            MoodSelectionView()
                        } label: {
                            Text("Check In")
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .frame(height: 52)
                                .background(Color.purple)
                                .clipShape(Capsule())
                        }

                        // MARK: - Feature Grid
                        LazyVGrid(
                            columns: [
                                GridItem(.flexible(), spacing: 16),
                                GridItem(.flexible(), spacing: 16)
                            ],
                            spacing: 16
                        ) {

                            NavigationLink {
                                AISupportView()
                            } label: {
                                featureCard(icon: "message", title: "Talk to AI")
                            }

                            NavigationLink {
                                SelfCareHubView()
                            } label: {
                                featureCard(icon: "heart", title: "Self-Care")
                            }

                            NavigationLink {
                                InsightsView()
                            } label: {
                                featureCard(icon: "chart.bar", title: "Insights")
                            }

                            NavigationLink {
                                ProfileView()
                            } label: {
                                featureCard(icon: "person.circle", title: "Profile")
                            }
                        }

                        // MARK: - Mood Summary
                        VStack(alignment: .leading, spacing: 12) {
                            Text("Mood Summary")
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundColor(.white)

                            Text("You've been feeling mostly calm this week.")
                                .font(.system(size: 14))
                                .foregroundColor(.white.opacity(0.7))

                            NavigationLink {
                                InsightsView()
                            } label: {
                                Text("View Details")
                                    .foregroundColor(.purple)
                            }
                        }
                        .padding()
                        .background(Color.white.opacity(0.08))
                        .cornerRadius(18)

                        // MARK: - Demo Therapist Alert
                        Button {
                            showOverwhelmedModal = true
                        } label: {
                            Text("Demo: Show Therapist Alert")
                                .font(.system(size: 12))
                                .foregroundColor(.white.opacity(0.6))
                                .frame(maxWidth: .infinity, alignment: .center)
                        }

                        Spacer()
                    }
                    .padding()
                }

                // ✅ PROGRAMMATIC NAVIGATION (HIDDEN)
                NavigationLink(
                    destination: ConnectWithTherapistView(),
                    isActive: $navigateToTherapist
                ) {
                    EmptyView()
                }
            }
            // MARK: - Therapist Modal
            .sheet(isPresented: $showOverwhelmedModal) {
                OverwhelmedSupportModal(
                    onConnect: {
                        showOverwhelmedModal = false
                        navigateToTherapist = true
                    },
                    onCancel: {
                        showOverwhelmedModal = false
                    }
                )
            }
        }
    }

    // MARK: - Feature Card UI
    private func featureCard(icon: String, title: String) -> some View {
        VStack(spacing: 12) {
            Image(systemName: icon)
                .font(.system(size: 22))
                .foregroundColor(.purple)

            Text(title)
                .font(.system(size: 14))
                .foregroundColor(.white)
        }
        .frame(maxWidth: .infinity)
        .frame(height: 110)
        .background(Color.white.opacity(0.08))
        .cornerRadius(18)
    }
}

#Preview {
    HomeView()
        .preferredColorScheme(.dark)
}
