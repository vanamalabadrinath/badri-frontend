import SwiftUI

struct ChatHistoryView: View {

    let history = [
        ("Today, 2:30 PM", "I've been feeling anxious about work..."),
        ("Yesterday, 9:15 AM", "I had trouble sleeping last night..."),
        ("Jun 15, 4:20 PM", "Today was a really good day..."),
        ("Jun 10, 11:05 AM", "I'm feeling overwhelmed with...")
    ]

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack(spacing: 16) {

                // Header
                HStack {
                    Button {
                        print("Back")
                    } label: {
                        Image(systemName: "arrow.left")
                            .foregroundColor(.white)
                    }

                    Spacer()

                    Text("Chat History")
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundColor(.white)

                    Spacer()
                }
                .padding()

                ScrollView {
                    VStack(spacing: 14) {
                        ForEach(history, id: \.0) { item in
                            VStack(alignment: .leading, spacing: 6) {
                                Text(item.0)
                                    .font(.system(size: 12))
                                    .foregroundColor(.white.opacity(0.6))

                                Text(item.1)
                                    .font(.system(size: 15))
                                    .foregroundColor(.white)
                            }
                            .padding()
                            .frame(maxWidth: .infinity)
                            .background(Color.white.opacity(0.12))
                            .cornerRadius(16)
                        }
                    }
                    .padding()
                }

                Spacer()
            }
        }
    }
}

#Preview {
    ChatHistoryView()
        .preferredColorScheme(.dark)
}
//
//  ChatHistoryView.swift
//  MindCare
//
//  Created by SAIL on 30/12/25.
//

