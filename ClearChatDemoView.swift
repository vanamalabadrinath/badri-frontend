import SwiftUI

// MARK: - Main Demo View (to show modal)
struct ClearChatDemoView: View {

    @State private var showModal = true

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            Button("Show Clear Chat Modal") {
                showModal = true
            }
            .foregroundColor(.white)

            if showModal {
                ClearChatHistoryModal(isPresented: $showModal) {
                    // Clear chat logic here
                    print("Chat history cleared")
                }
            }
        }
    }
}

// MARK: - Modal View
struct ClearChatHistoryModal: View {

    @Binding var isPresented: Bool
    let onClear: () -> Void

    var body: some View {
        ZStack {
            // Dimmed background
            Color.black.opacity(0.6)
                .ignoresSafeArea()
                .onTapGesture {
                    isPresented = false
                }

            // Modal Card
            VStack(spacing: 20) {

                // Close Button
                HStack {
                    Spacer()
                    Button {
                        isPresented = false
                    } label: {
                        Image(systemName: "xmark")
                            .foregroundColor(.gray)
                    }
                }

                // Warning Icon
                Circle()
                    .fill(Color.yellow.opacity(0.15))
                    .frame(width: 70, height: 70)
                    .overlay(
                        Image(systemName: "exclamationmark.triangle.fill")
                            .font(.title)
                            .foregroundColor(.yellow)
                    )

                // Title
                Text("Clear Chat History?")
                    .font(.title3)
                    .fontWeight(.bold)
                    .foregroundColor(.white)

                // Description
                Text("""
This will permanently delete all your conversation history with the AI assistant. This action cannot be undone.
""")
                    .font(.subheadline)
                    .foregroundColor(.gray)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)

                // Clear Button
                Button {
                    onClear()
                    isPresented = false
                } label: {
                    Text("Clear Now")
                        .foregroundColor(.yellow)
                        .fontWeight(.semibold)
                }
                .padding(.top, 8)

                // Cancel Button
                Button {
                    isPresented = false
                } label: {
                    Text("Cancel")
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color(red: 60/255, green: 70/255, blue: 85/255))
                        .cornerRadius(14)
                }

            }
            .padding()
            .frame(maxWidth: 320)
            .background(
                LinearGradient(
                    colors: [
                        Color(red: 25/255, green: 35/255, blue: 55/255),
                        Color(red: 20/255, green: 30/255, blue: 45/255)
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )
            )
            .cornerRadius(24)
        }
    }
}

// MARK: - Preview
struct ClearChatHistoryModal_Previews: PreviewProvider {
    static var previews: some View {
        ClearChatDemoView()
            .preferredColorScheme(.dark)
    }
}
//
//  ClearChatDemoView.swift
//  MindCare
//
//  Created by SAIL on 30/12/25.
//

