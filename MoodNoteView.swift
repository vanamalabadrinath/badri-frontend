import SwiftUI

struct MoodNoteView: View {

    @State private var note = ""

    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()

                VStack(spacing: 20) {
                    Spacer()

                    Text("Add a note")
                        .font(.system(size: 26, weight: .bold))
                        .foregroundColor(.white)

                    Text("What's making you feel this way? (Optional)")
                        .font(.system(size: 14))
                        .foregroundColor(.white.opacity(0.7))

                    TextEditor(text: $note)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .frame(height: 140)
                        .background(Color.white.opacity(0.12))
                        .cornerRadius(14)
                        .foregroundColor(.white)

                    HStack(spacing: 12) {

                        // BACK → MOOD INTENSITY
                        NavigationLink {
                            MoodIntensityView()
                        } label: {
                            Text("Back")
                                .frame(maxWidth: .infinity)
                                .frame(height: 44)
                                .background(Color.white.opacity(0.15))
                                .foregroundColor(.white)
                                .cornerRadius(12)
                        }

                        // SUBMIT → MOOD SUCCESS
                        NavigationLink {
                            MoodSuccessView()
                        } label: {
                            Text("Submit")
                                .frame(maxWidth: .infinity)
                                .frame(height: 44)
                                .background(Color.purple)
                                .foregroundColor(.white)
                                .cornerRadius(12)
                        }
                    }

                    Spacer()
                }
                .padding()
            }
        }
    }
}

#Preview {
    MoodNoteView()
        .preferredColorScheme(.dark)
}
