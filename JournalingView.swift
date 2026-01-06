import SwiftUI

struct JournalingView: View {

    @State private var titleText = ""
    @State private var journalText = ""

    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()

                VStack(spacing: 24) {

                    VStack(spacing: 12) {
                        TextField("Entry Title...", text: $titleText)
                            .foregroundColor(.white)
                            .padding()
                            .background(Color.black.opacity(0.3))
                            .cornerRadius(12)

                        TextEditor(text: $journalText)
                            .foregroundColor(.white)
                            .padding()
                            .background(Color.black.opacity(0.3))
                            .cornerRadius(12)
                            .frame(height: 250)
                    }
                    .padding()
                    .background(Color.black.opacity(0.4))
                    .cornerRadius(24)
                    .padding(.top)

                    Text("Your entries are private and secure")
                        .font(.caption)
                        .foregroundColor(.gray)

                    Spacer()
                }
                .padding()
            }
            .navigationTitle("Journaling")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button {} label: {
                        Image(systemName: "chevron.left")
                            .foregroundColor(.white)
                    }
                }

                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        saveJournal()
                    } label: {
                        Label("Save", systemImage: "square.and.arrow.down")
                    }
                }
            }
        }
    }

    func saveJournal() {
        print("Saved Journal:", titleText, journalText)
    }
}

// MARK: - Preview
struct JournalingView_Previews: PreviewProvider {
    static var previews: some View {
        JournalingView()
            .preferredColorScheme(.dark)
    }
}
//
//  JournalingView.swift
//  MindCare
//
//  Created by SAIL on 30/12/25.
//

