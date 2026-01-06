import SwiftUI

// MARK: - Main View
struct InsightsView: View {

    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()

                ScrollView {
                    VStack(spacing: 24) {

                        // Mood Overview
                        MoodOverviewCard()

                        // Mood Trends
                        MoodTrendsCard()

                        // Recent Entries
                        RecentEntriesCard()
                    }
                    .padding()
                }
            }
            .navigationTitle("Insights")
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
}

//
// MARK: - Mood Overview
//
struct MoodOverviewCard: View {

    let values: [CGFloat] = [60, 85, 45, 70, 90, 35, 55]
    let days = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"]

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {

            Label("Mood Overview", systemImage: "chart.bar")
                .foregroundColor(.white)
                .font(.headline)

            HStack(alignment: .bottom, spacing: 14) {
                ForEach(values.indices, id: \.self) { index in
                    VStack {
                        RoundedRectangle(cornerRadius: 6)
                            .fill(Color.purple)
                            .frame(width: 24, height: values[index])

                        Text(days[index])
                            .font(.caption)
                            .foregroundColor(.gray)
                    }
                }
            }
        }
        .padding()
        .background(Color(red: 28/255, green: 36/255, blue: 48/255))
        .cornerRadius(20)
    }
}

//
// MARK: - Mood Trends
//
struct MoodTrendsCard: View {

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {

            Label("Mood Trends", systemImage: "chart.line.uptrend.xyaxis")
                .foregroundColor(.white)
                .font(.headline)

            MoodProgressRow(
                title: "Happiness",
                value: 0.65,
                color: .green
            )

            MoodProgressRow(
                title: "Calmness",
                value: 0.40,
                color: .blue
            )

            MoodProgressRow(
                title: "Anxiety",
                value: 0.25,
                color: .yellow
            )
        }
        .padding()
        .background(Color(red: 28/255, green: 36/255, blue: 48/255))
        .cornerRadius(20)
    }
}

//
// MARK: - Progress Row
//
struct MoodProgressRow: View {

    let title: String
    let value: Double
    let color: Color

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Text(title)
                    .foregroundColor(.white)

                Spacer()

                Text("\(Int(value * 100))%")
                    .foregroundColor(.white)
            }

            ZStack(alignment: .leading) {
                Capsule()
                    .fill(Color.white.opacity(0.15))
                    .frame(height: 8)

                Capsule()
                    .fill(color)
                    .frame(width: CGFloat(value) * 250, height: 8)
            }
        }
    }
}

//
// MARK: - Recent Entries
//
struct RecentEntriesCard: View {

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {

            Label("Recent Entries", systemImage: "calendar")
                .foregroundColor(.white)
                .font(.headline)

            EntryRow(
                mood: "Calm",
                time: "Today, 9:30 AM",
                description: "Feeling peaceful after morning meditation."
            )

            EntryRow(
                mood: "Happy",
                time: "Yesterday, 2:15 PM",
                description: "Had a great lunch with friends."
            )

            EntryRow(
                mood: "Anxious",
                time: "Jun 15, 8:45 PM",
                description: "Worried about upcoming presentation."
            )
        }
        .padding()
        .background(Color(red: 28/255, green: 36/255, blue: 48/255))
        .cornerRadius(20)
    }
}

//
// MARK: - Entry Row
//
struct EntryRow: View {

    let mood: String
    let time: String
    let description: String

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {

            HStack {
                Text(mood)
                    .fontWeight(.semibold)
                    .foregroundColor(.white)

                Spacer()

                Text(time)
                    .font(.caption)
                    .foregroundColor(.gray)
            }

            Text(description)
                .font(.subheadline)
                .foregroundColor(.white.opacity(0.85))
        }
    }
}

// MARK: - Preview
struct InsightsView_Previews: PreviewProvider {
    static var previews: some View {
        InsightsView()
            .preferredColorScheme(.dark)
    }
}
//
//  InsightsView.swift
//  MindCare
//
//  Created by SAIL on 30/12/25.
//

