import SwiftUI

struct TherapistBookingView: View {

    let therapist: Therapist   // ✅ RECEIVES THERAPIST

    @State private var selectedDate = Date()
    @State private var selectedTime = "9:00 AM"
    @State private var selectedSession = "Chat"
    @State private var goToDetails = false

    private let times = [
        "9:00 AM", "10:00 AM", "11:00 AM",
        "12:00 PM", "3:00 PM", "4:00 PM"
    ]

    var body: some View {
        VStack {
            ScrollView {
                VStack(spacing: 24) {

                    Text("Book Session")
                        .foregroundColor(.white)
                        .font(.title2)

                    Text(therapist.name)
                        .foregroundColor(.gray)

                    DatePicker("", selection: $selectedDate, displayedComponents: .date)
                        .datePickerStyle(.graphical)
                        .colorScheme(.dark)

                    LazyVGrid(columns: Array(repeating: .init(.flexible()), count: 3)) {
                        ForEach(times, id: \.self) { time in
                            Button(time) {
                                selectedTime = time
                            }
                            .frame(maxWidth: .infinity, minHeight: 36)
                            .background(selectedTime == time ? .purple : .gray.opacity(0.3))
                            .foregroundColor(.white)
                            .cornerRadius(18)
                        }
                    }

                    sessionOption("Chat")
                    sessionOption("Phone Call")
                }
                .padding()
            }

            Button("Confirm Booking") {
                goToDetails = true
            }
            .frame(maxWidth: .infinity, minHeight: 52)
            .background(Color.purple)
            .foregroundColor(.white)
            .cornerRadius(16)
            .padding()

            NavigationLink(
                destination: BookingDetailsView(
                    therapist: therapist,
                    date: selectedDate,
                    time: selectedTime,
                    sessionType: selectedSession
                ),
                isActive: $goToDetails
            ) {
                EmptyView()
            }
        }
        .background(Color.black.ignoresSafeArea())
    }

    private func sessionOption(_ title: String) -> some View {
        Button {
            selectedSession = title
        } label: {
            HStack {
                Text(title)
                Spacer()
                Image(systemName: selectedSession == title ? "checkmark.circle.fill" : "circle")
            }
            .padding()
            .foregroundColor(.white)
            .background(Color.purple.opacity(selectedSession == title ? 0.3 : 0.15))
            .cornerRadius(14)
        }
    }
}

#Preview {
    TherapistBookingView(
        therapist: Therapist(
            name: "Dr. Sarah Mitchell",
            rating: 4.9,
            experience: 12,
            specialties: ["Anxiety"]
        )
    )
    .preferredColorScheme(.dark)
}
