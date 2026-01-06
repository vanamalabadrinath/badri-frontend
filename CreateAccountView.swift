import SwiftUI

struct CreateAccountView: View {

    @State private var fullName = ""
    @State private var email = ""
    @State private var password = ""
    @State private var age = ""
    @State private var selectedGender = "Male"

    @State private var showError = false
    @State private var errorMessage = ""
    @State private var goToVerify = false
    @State private var isLoading = false

    var body: some View {
        NavigationStack {
            ZStack {

                // Background
                LinearGradient(
                    colors: [
                        Color(red: 10/255, green: 20/255, blue: 40/255),
                        Color(red: 5/255, green: 10/255, blue: 25/255)
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()

                VStack(alignment: .leading, spacing: 18) {

                    Text("Create Account")
                        .font(.system(size: 32, weight: .bold))
                        .foregroundColor(.white)

                    Text("Start your wellness journey today")
                        .font(.system(size: 16))
                        .foregroundColor(.white.opacity(0.7))

                    field(title: "Full Name", placeholder: "John Doe", text: $fullName)
                    field(title: "Email", placeholder: "your@email.com", text: $email)
                    secureField(title: "Password", placeholder: "••••••••", text: $password)
                    field(title: "Age", placeholder: "25", text: $age, keyboard: .numberPad)

                    Text("Gender")
                        .foregroundColor(.white.opacity(0.7))
                        .padding(.top, 8)

                    HStack(spacing: 12) {
                        genderButton("Male")
                        genderButton("Female")
                        genderButton("Other")
                    }

                    Spacer()

                    // ✅ CREATE ACCOUNT BUTTON
                    Button {
                        registerUser()
                    } label: {
                        if isLoading {
                            ProgressView()
                                .tint(.white)
                                .frame(maxWidth: .infinity)
                                .frame(height: 50)
                        } else {
                            Text("Create Account")
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .frame(height: 50)
                        }
                    }
                    .background(Color.purple)
                    .clipShape(Capsule())
                    .disabled(isLoading)

                    NavigationLink(
                        destination: VerifyEmailView(),
                        isActive: $goToVerify
                    ) { EmptyView() }

                    HStack {
                        Text("Already have an account?")
                            .foregroundColor(.white.opacity(0.6))

                        NavigationLink {
                            LoginView()
                        } label: {
                            Text("Log In")
                                .foregroundColor(.purple)
                        }
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.bottom, 20)
                }
                .padding()
            }
            .alert("Error", isPresented: $showError) {
                Button("OK", role: .cancel) {}
            } message: {
                Text(errorMessage)
            }
        }
    }

    // MARK: - API CALL
    private func registerUser() {

        guard !fullName.isEmpty,
              !email.isEmpty,
              !password.isEmpty,
              !age.isEmpty else {
            errorMessage = "Please fill all fields"
            showError = true
            return
        }

        isLoading = true

        APIHandler.shared.postAPIValues(
            type: RegisterResponse.self,
            apiUrl: ServiceApi.Register,
            formData: [
                "full_name": fullName,
                "email": email,
                "password": password,
                "age": age,
                "gender": selectedGender
            ]
        ) { result in
            isLoading = false

            switch result {
            case .success(let response):
                if response.status == "success" {
                    goToVerify = true
                } else {
                    errorMessage = response.message
                    showError = true
                }

            case .failure(let error):
                errorMessage = error.localizedDescription
                showError = true
            }
        }
    }

    // MARK: - Components

    func field(
        title: String,
        placeholder: String,
        text: Binding<String>,
        keyboard: UIKeyboardType = .default
    ) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .foregroundColor(.white.opacity(0.7))

            TextField(placeholder, text: text)
                .keyboardType(keyboard)
                .padding()
                .background(Color.white.opacity(0.08))
                .cornerRadius(14)
                .foregroundColor(.white)
        }
    }

    func secureField(
        title: String,
        placeholder: String,
        text: Binding<String>
    ) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .foregroundColor(.white.opacity(0.7))

            SecureField(placeholder, text: text)
                .padding()
                .background(Color.white.opacity(0.08))
                .cornerRadius(14)
                .foregroundColor(.white)
        }
    }

    func genderButton(_ title: String) -> some View {
        Button {
            selectedGender = title
        } label: {
            Text(title)
                .foregroundColor(
                    selectedGender == title ? .white : .white.opacity(0.6)
                )
                .frame(maxWidth: .infinity)
                .padding(.vertical, 12)
                .background(
                    selectedGender == title
                    ? Color.purple
                    : Color.white.opacity(0.08)
                )
                .cornerRadius(20)
        }
    }
}

#Preview {
    CreateAccountView()
        .preferredColorScheme(.dark)
}
