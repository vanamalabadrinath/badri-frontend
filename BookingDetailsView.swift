import SwiftUI

struct BookingDetailsView: View {

    let therapist: Therapist
    let date: Date
    let time: String
    let sessionType: String

    @Environment(\.dismiss) private var dismiss
    @State private var goToRateExperience = false

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            ScrollView {
                VStack(spacing: 24) {

                    // MARK: - Back Button
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "chevron.left")
                            .foregroundColor(.white)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)

                    Text("Booking Details")
                        .font(.title2)
                        .foregroundColor(.white)

                    // MARK: - Therapist Info
                    VStack(alignment: .leading, spacing: 8) {
                        Text(therapist.name)
                            .fontWeight(.semibold)
                            .foregroundColor(.white)

                        Text("\(therapist.rating, specifier: "%.1f") ★ • \(therapist.experience) yrs")
                            .foregroundColor(.gray)

                        Text("Specialties: \(therapist.specialties.joined(separator: ", "))")
                            .font(.caption)
                            .foregroundColor(.gray)
                    }

                    Divider().background(Color.gray)

                    // MARK: - Session Info
                    VStack(alignment: .leading, spacing: 6) {
                        Text(date.formatted(date: .long, time: .omitted))
                        Text("Time: \(time)")
                        Text("Session: \(sessionType)")
                    }
                    .foregroundColor(.white)

                    Divider().background(Color.gray)

                    // MARK: - RATE EXPERIENCE BUTTON (ONLY)
                    NavigationLink(
                        destination: RateExperienceView(therapist: therapist),
                        isActive: $goToRateExperience
                    ) {
                        EmptyView()
                    }

                    Button {
                        goToRateExperience = true
                    } label: {
                        HStack(spacing: 8) {
                            Image(systemName: "star.fill")
                            Text("Rate Your Experience")
                                .fontWeight(.semibold)
                        }
                        .frame(maxWidth: .infinity, minHeight: 48)
                        .background(Color.purple)
                        .foregroundColor(.white)
                        .cornerRadius(14)
                    }

                    Spacer()
                }
                .padding()
            }
        }
    }
}

#Preview {
    NavigationStack {
        BookingDetailsView(
            therapist: Therapist(
                name: "Dr. Sarah Mitchell",
                rating: 4.9,
                experience: 12,
                specialties: ["Anxiety", "Depression"]
            ),
            date: Date(),
            time: "10:00 AM",
            sessionType: "Chat"
        )
    }
    .preferredColorScheme(.dark)
}
