import SwiftUI

struct LoginView: View {

    @State private var email = ""
    @State private var password = ""

    @State private var showError = false
    @State private var errorMessage = ""
    @State private var goToHome = false
    @State private var isLoading = false

    var body: some View {
            ZStack {

                // Background
                LinearGradient(
                    colors: [
                        Color(red: 12/255, green: 20/255, blue: 45/255),
                        Color(red: 5/255, green: 10/255, blue: 25/255)
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()

                VStack(spacing: 20) {
                    Spacer()

                    Text("MindCare")
                        .font(.system(size: 28, weight: .bold))
                        .foregroundColor(.white)

                    Text("Welcome Back")
                        .font(.system(size: 26, weight: .bold))
                        .foregroundColor(.white)

                    Text("Continue your wellness journey")
                        .foregroundColor(.white.opacity(0.7))

                    // Google (UI only for now)
                    NavigationLink {
                        HomeView()
                    } label: {
                        HStack {
                            Image(systemName: "g.circle.fill")
                            Text("Continue with Google")
                        }
                        .foregroundColor(.black)
                        .frame(maxWidth: .infinity)
                        .frame(height: 48)
                        .background(Color.white)
                        .cornerRadius(24)
                    }

                    Text("or continue with email")
                        .foregroundColor(.white.opacity(0.6))

                    field(
                        title: "Email",
                        placeholder: "your@email.com",
                        text: $email
                    )

                    secureField(
                        title: "Password",
                        text: $password
                    )

                    HStack {
                        Spacer()
                        NavigationLink {
                            ForgotPasswordView()
                        } label: {
                            Text("Forgot Password?")
                                .foregroundColor(.purple)
                        }
                    }

                    // ✅ LOGIN BUTTON
                    Button {
                        loginUser()
                    } label: {
                        if isLoading {
                            ProgressView()
                                .tint(.white)
                                .frame(maxWidth: .infinity)
                                .frame(height: 48)
                        } else {
                            Text("Login")
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .frame(height: 48)
                        }
                    }
                    .background(Color.purple)
                    .clipShape(Capsule())
                    .padding(.top, 10)
                    .disabled(isLoading)

                    // Hidden navigation
                    NavigationLink(
                        destination: HomeView(),
                        isActive: $goToHome
                    ) { EmptyView() }

                    HStack {
                        Text("Don't have an account?")
                            .foregroundColor(.white.opacity(0.6))

                        NavigationLink {
                            CreateAccountView()
                        } label: {
                            Text("Create Account")
                                .foregroundColor(.purple)
                        }
                    }

                    Spacer()
                }
                .padding()
            }
            .alert("Login Failed", isPresented: $showError) {
                Button("OK", role: .cancel) {}
            } message: {
                Text(errorMessage)
            }
        
    }

    // MARK: - LOGIN API
    private func loginUser() {

        guard !email.isEmpty, !password.isEmpty else {
            errorMessage = "Please enter email and password"
            showError = true
            return
        }

        isLoading = true

        APIHandler.shared.postAPIValues(
            type: LoginResponse.self,
            apiUrl: ServiceApi.login,
            formData: [
                "email": email,
                "password": password
            ]
        ) { result in
            isLoading = false

            switch result {
            case .success(let response):
                if response.status == "success" {
                    goToHome = true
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
        text: Binding<String>
    ) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .foregroundColor(.white.opacity(0.7))

            TextField(placeholder, text: text)
                .padding()
                .background(Color.white.opacity(0.12))
                .cornerRadius(14)
                .foregroundColor(.white)
        }
    }

    func secureField(
        title: String,
        text: Binding<String>
    ) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .foregroundColor(.white.opacity(0.7))

            SecureField("••••••••", text: text)
                .padding()
                .background(Color.white.opacity(0.12))
                .cornerRadius(14)
                .foregroundColor(.white)
        }
    }
}

#Preview {
    LoginView()
        .preferredColorScheme(.dark)
}
