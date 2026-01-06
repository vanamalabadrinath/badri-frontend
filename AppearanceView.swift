import SwiftUI

// MARK: - Appearance View
struct AppearanceView: View {

    @State private var isDarkMode: Bool = true
    @State private var fontSize: Double = 16
    @State private var highContrast: Bool = false

    var body: some View {
        NavigationView {
            ZStack {
                Color.black
                    .ignoresSafeArea()

                VStack(spacing: 20) {

                    // MARK: - Theme Mode Card
                    AppearanceCard {
                        HStack(spacing: 12) {
                            Image(systemName: "moon.fill")
                                .foregroundColor(.purple)
                                .frame(width: 36, height: 36)
                                .background(Color.purple.opacity(0.15))
                                .cornerRadius(10)

                            VStack(alignment: .leading, spacing: 4) {
                                Text("Theme Mode")
                                    .foregroundColor(.white)
                                    .fontWeight(.semibold)

                                Text("Choose your preferred theme")
                                    .font(.caption)
                                    .foregroundColor(.gray)
                            }
                        }

                        HStack(spacing: 12) {
                            ThemeButton(
                                title: "Dark",
                                isSelected: isDarkMode
                            ) {
                                isDarkMode = true
                            }

                            ThemeButton(
                                title: "Light",
                                isSelected: !isDarkMode
                            ) {
                                isDarkMode = false
                            }
                        }
                        .padding(.top, 12)
                    }

                    // MARK: - Font Size Card
                    AppearanceCard {
                        HStack(spacing: 12) {
                            Image(systemName: "textformat")
                                .foregroundColor(.purple)
                                .frame(width: 36, height: 36)
                                .background(Color.purple.opacity(0.15))
                                .cornerRadius(10)

                            VStack(alignment: .leading, spacing: 4) {
                                Text("Font Size")
                                    .foregroundColor(.white)
                                    .fontWeight(.semibold)

                                Text("Adjust text size for better readability")
                                    .font(.caption)
                                    .foregroundColor(.gray)
                            }
                        }

                        VStack(spacing: 12) {
                            Slider(value: $fontSize, in: 12...24, step: 1)
                                .accentColor(.purple)

                            HStack {
                                Text("Small")
                                Spacer()
                                Text("\(Int(fontSize))px")
                                    .foregroundColor(.purple)
                                Spacer()
                                Text("Large")
                            }
                            .font(.caption)
                            .foregroundColor(.gray)

                            Text("Preview text at selected size")
                                .font(.system(size: fontSize))
                                .foregroundColor(.gray)
                        }
                        .padding(.top, 12)
                    }

                    // MARK: - High Contrast Card
                    AppearanceCard {
                        HStack {
                            HStack(spacing: 12) {
                                Image(systemName: "eye.fill")
                                    .foregroundColor(.purple)
                                    .frame(width: 36, height: 36)
                                    .background(Color.purple.opacity(0.15))
                                    .cornerRadius(10)

                                VStack(alignment: .leading, spacing: 4) {
                                    Text("High Contrast Mode")
                                        .foregroundColor(.white)
                                        .fontWeight(.semibold)

                                    Text("Enhance visibility with increased contrast")
                                        .font(.caption)
                                        .foregroundColor(.gray)
                                }
                            }

                            Spacer()

                            Toggle("", isOn: $highContrast)
                                .labelsHidden()
                                .toggleStyle(SwitchToggleStyle(tint: .purple))
                        }
                    }

                    Spacer()
                }
                .padding()
            }
            .navigationTitle("Appearance")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

// MARK: - Reusable Card
struct AppearanceCard<Content: View>: View {

    let content: Content

    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            content
        }
        .padding()
        .background(Color(red: 28/255, green: 36/255, blue: 48/255))
        .cornerRadius(20)
    }
}

// MARK: - Theme Button
struct ThemeButton: View {

    let title: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .fontWeight(.semibold)
                .foregroundColor(isSelected ? .white : .gray)
                .frame(maxWidth: .infinity)
                .padding()
                .background(
                    isSelected ? Color.purple : Color.gray.opacity(0.25)
                )
                .cornerRadius(12)
        }
    }
}

// MARK: - Preview
struct AppearanceView_Previews: PreviewProvider {
    static var previews: some View {
        AppearanceView()
            .preferredColorScheme(.dark)
    }
}
//
//  AppearanceView.swift
//  MindCare
//
//  Created by SAIL on 30/12/25.
//

