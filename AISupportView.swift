import SwiftUI

struct AISupportView: View {

    @State private var messageText = ""

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack(spacing: 16) {

                // Top Bar
                HStack {
                    Button {
                        print("Back")
                    } label: {
                        Image(systemName: "arrow.left")
                            .foregroundColor(.white)
                    }

                    Spacer()

                    Text("AI Support")
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundColor(.white)

                    Spacer()

                    Button {
                        print("History")
                    } label: {
                        Image(systemName: "clock.arrow.circlepath")
                            .foregroundColor(.white)
                    }
                }
                .padding()

                // AI Message Bubble
                VStack(alignment: .leading) {
                    Text("Hi there! I'm your AI companion. How can I support you today?")
                        .foregroundColor(.white)
                        .padding()
                }
                .background(Color.white.opacity(0.12))
                .cornerRadius(16)
                .padding(.horizontal)

                Spacer()

                // Message Input
                HStack(spacing: 12) {
                    TextField("Type your message...", text: $messageText)
                        .padding()
                        .background(Color.white.opacity(0.12))
                        .cornerRadius(22)
                        .foregroundColor(.white)

                    Button {
                        print("Send message")
                        messageText = ""
                    } label: {
                        Image(systemName: "paperplane.fill")
                            .foregroundColor(.white)
                            .frame(width: 44)
                            .frame(height: 44)
                            .background(Color.purple)
                            .clipShape(Circle())
                    }
                }
                .padding()
            }
        }
    }
}

#Preview {
    AISupportView()
        .preferredColorScheme(.dark)
}
//
//  AISupportView.swift
//  MindCare
//
//  Created by SAIL on 30/12/25.
//

