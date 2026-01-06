import SwiftUI

struct RateExperienceView: View {

    // MARK: - Input
    let therapist: Therapist

    // MARK: - Environment
    @Environment(\.dismiss) private var dismiss

    // MARK: - State
    @State private var rating: Int = 0
    @State private var review: String = ""   // ✅ NEW

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [
                    Color(red: 10/255, green: 20/255, blue: 40/255),
                    Color(red: 5/255, green: 10/255, blue: 25/255)
                ],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            VStack(spacing: 28) {

                // MARK: - Therapist Info
                VStack(spacing: 12) {
                    Image(systemName: "person.crop.circle.fill")
                        .resizable()
                        .frame(width: 110, height: 110)
                        .foregroundColor(.white)

                    Text(therapist.name)
                        .foregroundColor(.white)
                        .font(.title3)
                        .fontWeight(.semibold)

                    Text("How was your session?")
                        .foregroundColor(.gray)
                        .font(.subheadline)
                }

                // MARK: - Rating Stars
                VStack(spacing: 14) {
                    Text("Rate Your Experience")
                        .foregroundColor(.white)
                        .fontWeight(.semibold)

                    HStack(spacing: 14) {
                        ForEach(1...5, id: \.self) { star in
                            Image(systemName: star <= rating ? "star.fill" : "star")
                                .resizable()
                                .frame(width: 32, height: 32)
                                .foregroundColor(star <= rating ? .yellow : .gray)
                                .onTapGesture {
                                    rating = star
                                }
                        }
                    }
                }

                // MARK: - Review Field ✅
                VStack(alignment: .leading, spacing: 8) {
                    Text("Write a Review")
                        .foregroundColor(.white)
                        .fontWeight(.semibold)

                    TextEditor(text: $review)
                        .frame(height: 120)
                        .padding(10)
                        .foregroundColor(.white)
                        .background(Color(red: 28/255, green: 36/255, blue: 48/255))
                        .cornerRadius(16)
                        .overlay(
                            RoundedRectangle(cornerRadius: 16)
                                .stroke(Color.white.opacity(0.1))
                        )
                }

                // MARK: - Info Card
                HStack(spacing: 8) {
                    Image(systemName: "lightbulb.fill")
                        .foregroundColor(.yellow)

                    Text("Your rating helps us improve therapist recommendations")
                        .foregroundColor(.white.opacity(0.85))
                        .font(.caption)
                }
                .padding()
                .background(Color.teal.opacity(0.85))
                .cornerRadius(16)

                // MARK: - Submit Button
                Button {
                    submitRating()
                } label: {
                    Text("Submit Rating")
                        .foregroundColor(.white)
                        .fontWeight(.semibold)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(rating == 0 ? Color.gray : Color.black)
                        .cornerRadius(30)
                }
                .disabled(rating == 0)

                Spacer()
            }
            .padding()
        }
        .navigationTitle("Rate Your Experience")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button {
                    dismiss()
                } label: {
                    Image(systemName: "chevron.left")
                        .foregroundColor(.white)
                }
            }
        }
    }

    // MARK: - Submit Action
    private func submitRating() {
        print("Therapist:", therapist.name)
        print("Rating:", rating)
        print("Review:", review)   // ✅ NEW
        dismiss()
    }
}

#Preview {
    NavigationStack {
        RateExperienceView(
            therapist: Therapist(
                name: "Dr. Sarah Mitchell",
                rating: 4.9,
                experience: 12,
                specialties: ["Anxiety", "Depression"]
            )
        )
    }
    .preferredColorScheme(.dark)
}
