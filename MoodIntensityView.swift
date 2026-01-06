import SwiftUI

struct MoodIntensityView: View {

    @State private var selected = 3

    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()

                VStack(spacing: 30) {
                    Spacer()

                    Text("How intense is this feeling?")
                        .font(.system(size: 26, weight: .bold))
                        .foregroundColor(.white)
                        .multilineTextAlignment(.center)

                    Text("Rate the intensity of your emotion")
                        .font(.system(size: 14))
                        .foregroundColor(.white.opacity(0.7))

                    VStack(spacing: 12) {
                        HStack {
                            Text("Mild")
                            Spacer()
                            Text("Strong")
                        }
                        .foregroundColor(.white.opacity(0.6))

                        HStack(spacing: 14) {
                            ForEach(1...5, id: \.self) { value in
                                Button {
                                    selected = value
                                } label: {
                                    Text("\(value)")
                                        .foregroundColor(.white)
                                        .frame(width: 44)
                                        .frame(height: 44)
                                        .background(
                                            selected == value
                                            ? Color.purple
                                            : Color.white.opacity(0.15)
                                        )
                                        .clipShape(Circle())
                                }
                            }
                        }
                    }

                    // CONTINUE → MOOD NOTE VIEW
                    NavigationLink {
                        MoodNoteView()   // ✅ your existing slide
                    } label: {
                        Text("Continue")
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .frame(height: 48)
                            .background(Color.purple)
                            .clipShape(Capsule())
                    }

                    Spacer()
                }
                .padding()
            }
        }
    }
}

#Preview {
    MoodIntensityView()
        .preferredColorScheme(.dark)
}
