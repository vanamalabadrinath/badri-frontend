import SwiftUI

// MARK: - Main View
struct BreathingExerciseView: View {

    @State private var phase: BreathingPhase = .idle
    @State private var scale: CGFloat = 1.0
    @State private var selectedRhythm: Rhythm = .box
    @State private var timer: Timer?

    var body: some View {
        NavigationStack {
            ZStack {
                LinearGradient(
                    colors: [
                        Color(red: 10/255, green: 18/255, blue: 35/255),
                        Color(red: 25/255, green: 35/255, blue: 70/255)
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()

                VStack(spacing: 32) {

                    Spacer()

                    // MARK: - Breathing Circle
                    ZStack {
                        Circle()
                            .fill(
                                LinearGradient(
                                    colors: [.purple, .blue],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                            .frame(width: 220, height: 220)
                            .scaleEffect(scale)
                            .shadow(color: .purple.opacity(0.6), radius: 25)

                        VStack(spacing: 8) {
                            Text(phase.title)
                                .font(.title)
                                .fontWeight(.bold)
                                .foregroundColor(.white)

                            if phase == .idle {
                                Text("Tap to begin")
                                    .font(.subheadline)
                                    .foregroundColor(.white.opacity(0.7))
                            }
                        }
                    }
                    .onTapGesture {
                        startBreathing()
                    }

                    // MARK: - Rhythm Section
                    VStack(spacing: 16) {
                        Text("Choose Your Rhythm")
                            .font(.headline)
                            .foregroundColor(.white)

                        RhythmButton(
                            title: "Box Breathing",
                            selected: selectedRhythm == .box
                        ) {
                            changeRhythm(.box)
                        }

                        RhythmButton(
                            title: "Calm",
                            selected: selectedRhythm == .calm
                        ) {
                            changeRhythm(.calm)
                        }

                        RhythmButton(
                            title: "Deep Relaxation",
                            selected: selectedRhythm == .deep
                        ) {
                            changeRhythm(.deep)
                        }
                    }

                    Spacer()
                }
                .padding()
            }
            .navigationTitle("Breathing Exercise")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button {
                        stopBreathing()
                    } label: {
                        Image(systemName: "chevron.left")
                            .foregroundColor(.white)
                    }
                }
            }
        }
    }

    // MARK: - Rhythm Change (✅ FIX)
    private func changeRhythm(_ rhythm: Rhythm) {
        stopBreathing()
        selectedRhythm = rhythm
    }

    // MARK: - Breathing Logic
    private func startBreathing() {
        guard phase == .idle else { return }
        nextPhase()
    }

    private func nextPhase() {
        phase = phase.next
        animateScale()

        timer?.invalidate()
        timer = Timer.scheduledTimer(withTimeInterval: selectedRhythm.duration, repeats: false) { _ in
            nextPhase()
        }
    }

    private func animateScale() {
        withAnimation(.easeInOut(duration: selectedRhythm.duration)) {
            scale = phase == .inhale ? 1.25 : 1.0
        }
    }

    private func stopBreathing() {
        timer?.invalidate()
        timer = nil
        phase = .idle
        scale = 1.0
    }
}

// MARK: - Breathing Phase
enum BreathingPhase {
    case idle, inhale, hold, exhale

    var title: String {
        switch self {
        case .idle: return "Start"
        case .inhale: return "Inhale"
        case .hold: return "Hold"
        case .exhale: return "Exhale"
        }
    }

    var next: BreathingPhase {
        switch self {
        case .idle: return .inhale
        case .inhale: return .hold
        case .hold: return .exhale
        case .exhale: return .inhale
        }
    }
}

// MARK: - Rhythm
enum Rhythm {
    case box, calm, deep

    var duration: Double {
        switch self {
        case .box: return 4
        case .calm: return 6
        case .deep: return 8
        }
    }
}

// MARK: - Rhythm Button
struct RhythmButton: View {

    let title: String
    let selected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding()
                .background(
                    selected ? Color.purple : Color.black.opacity(0.3)
                )
                .clipShape(RoundedRectangle(cornerRadius: 14))
        }
    }
}

// MARK: - Preview
#Preview {
    BreathingExerciseView()
        .preferredColorScheme(.dark)
}
