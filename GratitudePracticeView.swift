import SwiftUI

// MARK: - Model
struct GratitudeEntry: Identifiable {
    let id = UUID()
    let text: String
    let date: String
}

// MARK: - View
struct GratitudePracticeView: View {

    @State private var gratitudeText: String = ""
    @State private var entries: [GratitudeEntry] = [
        GratitudeEntry(text: "My supportive family", date: "2024-01-15"),
        GratitudeEntry(text: "A beautiful sunset today", date: "2024-01-14"),
        GratitudeEntry(text: "Good health and energy", date: "2024-01-13")
    ]

    var body: some View {
        NavigationStack {
            ZStack {
                Color.black
                    .ignoresSafeArea()

                ScrollView {
                    VStack(alignment: .leading, spacing: 24) {

                        // Gratitude Card
                        VStack(alignment: .leading, spacing: 16) {
                            HStack {
                                Image(systemName: "sparkles")
                                    .foregroundColor(.white)

                                Text("What are you grateful for today?")
                                    .font(.headline)
                                    .fontWeight(.bold)
                                    .foregroundColor(.white)
                            }

                            TextEditor(text: $gratitudeText)
                                .frame(height: 120)
                                .padding(8)
                                .background(Color.black.opacity(0.3))
                                .cornerRadius(12)
                                .overlay(
                                    Group {
                                        if gratitudeText.isEmpty {
                                            Text("Express your gratitude...")
                                                .foregroundColor(.white.opacity(0.6))
                                                .padding(.horizontal, 16)
                                                .padding(.vertical, 12)
                                                .frame(maxWidth: .infinity, alignment: .leading)
                                        }
                                    }
                                )

                            Button {
                                saveEntry()
                            } label: {
                                HStack {
                                    Image(systemName: "square.and.arrow.down")
                                    Text("Save Entry")
                                }
                                .foregroundColor(.white)
                            }
                        }
                        .padding()
                        .background(
                            LinearGradient(
                                colors: [.orange, .yellow],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .cornerRadius(24)

                        // Past Entries
                        Text("Past Entries")
                            .font(.headline)
                            .foregroundColor(.white)

                        VStack(spacing: 16) {
                            ForEach(entries) { entry in
                                PastEntryCard(entry: entry)
                            }
                        }
                    }
                    .padding()
                }
            }
            .navigationTitle("Gratitude Practice")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button {} label: {
                        Image(systemName: "chevron.left")
                            .foregroundColor(.white)
                    }
                }
            }
        }
    }

    // MARK: - Save Logic
    func saveEntry() {
        guard !gratitudeText.isEmpty else { return }

        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd"

        let newEntry = GratitudeEntry(
            text: gratitudeText,
            date: dateFormatter.string(from: Date())
        )

        entries.insert(newEntry, at: 0)
        gratitudeText = ""
    }
}

// MARK: - Past Entry Card
struct PastEntryCard: View {

    let entry: GratitudeEntry

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(entry.text)
                .foregroundColor(.white)
                .font(.body)

            Text(entry.date)
                .foregroundColor(.gray)
                .font(.caption)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(red: 28/255, green: 36/255, blue: 48/255))
        .cornerRadius(16)
    }
}

// MARK: - Preview
struct GratitudePracticeView_Previews: PreviewProvider {
    static var previews: some View {
        GratitudePracticeView()
            .preferredColorScheme(.dark)
    }
}
//
//  GratitudePracticeView.swift
//  MindCare
//
//  Created by SAIL on 30/12/25.
//

