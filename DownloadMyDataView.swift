import SwiftUI

struct DownloadMyDataView: View {

    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationView {
            ZStack {
                // Background
                LinearGradient(
                    colors: [
                        Color(red: 10/255, green: 20/255, blue: 40/255),
                        Color(red: 15/255, green: 30/255, blue: 65/255)
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()

                ScrollView {
                    VStack(spacing: 24) {

                        // Icon
                        Circle()
                            .fill(Color.teal)
                            .frame(width: 90, height: 90)
                            .overlay(
                                Image(systemName: "doc.text.fill")
                                    .font(.title)
                                    .foregroundColor(.white)
                            )

                        // Title
                        Text("Export Your Data")
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundColor(.white)

                        // Description
                        Text("""
Download a complete copy of your data including mood logs, journal entries, chat history, and account information.

Your data will be exported in JSON format.
""")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal)

                        // What's Included
                        VStack(alignment: .leading, spacing: 12) {
                            Text("What's included:")
                                .foregroundColor(.white)
                                .fontWeight(.semibold)

                            DataItem(text: "Profile information")
                            DataItem(text: "Mood check-in history")
                            DataItem(text: "Journal entries")
                            DataItem(text: "AI chat conversations")
                            DataItem(text: "Therapist session records")
                        }
                        .padding()
                        .background(Color(red: 28/255, green: 36/255, blue: 48/255))
                        .cornerRadius(20)

                        // Export Button
                        Button {
                            exportData()
                        } label: {
                            HStack {
                                Image(systemName: "arrow.down.circle.fill")
                                Text("Export My Data")
                                    .fontWeight(.semibold)
                            }
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.black)
                            .cornerRadius(18)
                            .shadow(color: .teal.opacity(0.6), radius: 12)
                        }

                        // Footer
                        Text("The download will begin automatically once your data is ready")
                            .font(.caption)
                            .foregroundColor(.gray)
                            .multilineTextAlignment(.center)

                        Spacer(minLength: 20)
                    }
                    .padding()
                }
            }
            .navigationTitle("Download My Data")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                // ✅ REAL BACK BUTTON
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
    }

    // MARK: - Mock Export
    private func exportData() {
        print("Export started...")
    }
}

// MARK: - Bullet Item
struct DataItem: View {

    let text: String

    var body: some View {
        HStack(spacing: 8) {
            Circle()
                .fill(Color.teal)
                .frame(width: 6, height: 6)

            Text(text)
                .foregroundColor(.gray)
                .font(.subheadline)
        }
    }
}

// MARK: - Preview
struct DownloadMyDataView_Previews: PreviewProvider {
    static var previews: some View {
        NavigationView {
            DownloadMyDataView()
        }
        .preferredColorScheme(.dark)
    }
}
