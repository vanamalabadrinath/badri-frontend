import SwiftUI

struct GuidedMeditationView: View {
    
    @State private var selectedDuration: Int = 5
    @State private var isPlaying = false
    
    var body: some View {
        NavigationStack {
            ZStack {
                // Background
                LinearGradient(
                    colors: [
                        Color(red: 10/255, green: 18/255, blue: 40/255),
                        Color(red: 35/255, green: 40/255, blue: 120/255)
                    ],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()
                
                VStack(spacing: 24) {
                    
                    Spacer()
                    
                    // Play Button
                    ZStack {
                        Circle()
                            .fill(Color.white.opacity(0.12))
                            .frame(width: 180, height: 180)
                        
                        Button {
                            isPlaying.toggle()
                        } label: {
                            Image(systemName: isPlaying ? "pause.fill" : "play.fill")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 40)
                                .foregroundColor(.white)
                        }
                    }
                    
                    // Title
                    Text("Find Your Peace")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                    
                    Text("Select duration and begin your journey")
                        .font(.subheadline)
                        .foregroundColor(.white.opacity(0.7))
                    
                    // Duration Buttons
                    HStack(spacing: 16) {
                        DurationButton(time: 5, selected: $selectedDuration)
                        DurationButton(time: 10, selected: $selectedDuration)
                        DurationButton(time: 15, selected: $selectedDuration)
                    }
                    
                    Spacer()
                }
                .padding()
            }
            .navigationTitle("Guided Meditation")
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

// MARK: - Duration Button
struct DurationButton: View {
    
    let time: Int
    @Binding var selected: Int
    
    var body: some View {
        Button {
            selected = time
        } label: {
            VStack {
                Text("\(time)")
                    .font(.headline)
                Text("min")
                    .font(.caption)
            }
            .foregroundColor(.white)
            .frame(width: 70, height: 70)
            .background(
                selected == time
                ? Color.purple
                : Color.black.opacity(0.3)
            )
            .clipShape(RoundedRectangle(cornerRadius: 16))
        }
    }
}

// MARK: - Preview
struct GuidedMeditationView_Previews: PreviewProvider {
    static var previews: some View {
        GuidedMeditationView()
            .preferredColorScheme(.dark)
    }
}
//
//  GuidedMeditationView.swift
//  MindCare
//
//  Created by SAIL on 30/12/25.
//

