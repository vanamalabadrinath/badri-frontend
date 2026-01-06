import SwiftUI

struct EditProfileView: View {

    // MARK: - Local State
    @State private var name: String = "Alex Johnson"
    @State private var email: String = "alex@example.com"
    @State private var age: String = "24"
    @State private var phone: String = "9876543210"
    @State private var gender: String = "Male"

    // Replace with logged-in user id
    let userId: String = "1"

    @State private var isLoading = false
    @State private var showAlert = false
    @State private var alertMessage = ""

    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack(spacing: 24) {

                // Avatar
                Circle()
                    .fill(Color.purple)
                    .frame(width: 100, height: 100)
                    .overlay(
                        Text(String(name.prefix(1)))
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                    )

                inputField(title: "Name", text: $name)

                inputField(
                    title: "Email",
                    text: $email,
                    keyboard: .emailAddress
                )

                inputField(
                    title: "Age",
                    text: $age,
                    keyboard: .numberPad
                )

                VStack(alignment: .leading, spacing: 10) {
                    Text("Gender")
                        .foregroundColor(.gray)

                    HStack(spacing: 12) {
                        genderButton("Male")
                        genderButton("Female")
                        genderButton("Other")
                    }
                }

                inputField(
                    title: "Phone Number",
                    text: $phone,
                    keyboard: .numberPad
                )

                // SAVE BUTTON
                Button {
                    updateProfile()
                } label: {
                    if isLoading {
                        ProgressView()
                            .tint(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                    } else {
                        Text("Save Changes")
                            .fontWeight(.semibold)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                    }
                }
                .background(
                    LinearGradient(
                        colors: [.blue, .purple],
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )
                .cornerRadius(18)
                .disabled(isLoading)

                Spacer()
            }
            .padding()
        }
        .navigationTitle("Edit Profile")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button {
                    dismiss()
                } label: {
                    Image(systemName: "chevron.left")
                        .foregroundColor(.white)
                }
            }
        }
        .alert("Update Profile", isPresented: $showAlert) {
            Button("OK") {
                if alertMessage.contains("successfully") {
                    dismiss()
                }
            }
        } message: {
            Text(alertMessage)
        }
    }

    // MARK: - API CALL
    private func updateProfile() {

        guard !name.isEmpty,
              !email.isEmpty,
              !age.isEmpty,
              !phone.isEmpty else {
            alertMessage = "All fields are required"
            showAlert = true
            return
        }

        isLoading = true

        APIHandler.shared.postAPIValues(
            type: UpdateProfileResponse.self,
            apiUrl: ServiceApi.baseURL + "update_profile.php",
            formData: [
                "user_id": userId,
                "full_name": name,
                "email": email,
                "age": age,
                "gender": gender,
                "phone": phone
            ]
        ) { result in
            isLoading = false

            switch result {
            case .success(let response):
                alertMessage = response.message
                showAlert = true

            case .failure(let error):
                alertMessage = error.localizedDescription
                showAlert = true
            }
        }
    }

    // MARK: - Reusable Components

    func inputField(
        title: String,
        text: Binding<String>,
        keyboard: UIKeyboardType = .default
    ) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .foregroundColor(.gray)

            TextField(title, text: text)
                .keyboardType(keyboard)
                .autocapitalization(.none)
                .foregroundColor(.white)
                .padding()
                .background(fieldBackground)
                .cornerRadius(14)
        }
    }

    func genderButton(_ value: String) -> some View {
        Button {
            gender = value
        } label: {
            Text(value)
                .foregroundColor(
                    gender == value ? .white : .white.opacity(0.6)
                )
                .frame(maxWidth: .infinity)
                .padding(.vertical, 12)
                .background(
                    gender == value
                    ? Color.purple
                    : fieldBackground
                )
                .cornerRadius(18)
        }
    }

    private var fieldBackground: Color {
        Color(red: 28/255, green: 36/255, blue: 48/255)
    }
}

#Preview {
    NavigationStack {
        EditProfileView()
    }
    .preferredColorScheme(.dark)
}
