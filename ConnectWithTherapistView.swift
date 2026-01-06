import SwiftUI

// MARK: - Model
struct Therapist: Identifiable {
    let id = UUID()
    let name: String
    let rating: Double
    let experience: Int
    let specialties: [String]
}

struct ConnectWithTherapistView: View {

    private let therapists: [Therapist] = [
        Therapist(
            name: "Dr. Sarah Mitchell",
            rating: 4.9,
            experience: 12,
            specialties: ["Anxiety", "Depression"]
        ),
        Therapist(
            name: "Dr. James Chen",
            rating: 4.8,
            experience: 15,
            specialties: ["Trauma", "Stress"]
        ),
        Therapist(
            name: "Dr. Maya Patel",
            rating: 4.9,
            experience: 10,
            specialties: ["Anxiety", "Mindfulness"]
        )
    ]

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            ScrollView {
                VStack(spacing: 18) {
                    ForEach(therapists) { therapist in
                        therapistCard(therapist)
                    }
                }
                .padding()
            }
        }
        .navigationTitle("Connect With a Therapist")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func therapistCard(_ therapist: Therapist) -> some View {
        VStack(alignment: .leading, spacing: 14) {

            VStack(alignment: .leading, spacing: 6) {
                Text(therapist.name)
                    .foregroundColor(.white)
                    .fontWeight(.semibold)

                // ✅ FIXED RATING FORMAT
                Text("\(therapist.rating, specifier: "%.1f") ★ • \(therapist.experience) yrs")
                    .foregroundColor(.gray)
                    .font(.caption)
            }

            NavigationLink {
                TherapistBookingView(therapist: therapist)
            } label: {
                Text("Book Now")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.purple)
                    .foregroundColor(.white)
                    .cornerRadius(14)
            }
        }
        .padding()
        .background(Color.white.opacity(0.08))
        .cornerRadius(22)
    }
}

#Preview {
    NavigationStack {
        ConnectWithTherapistView()
    }
    .preferredColorScheme(.dark)
}
