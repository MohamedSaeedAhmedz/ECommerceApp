import SwiftUI

struct SignUpView: View {
    @State private var fullName = ""
    @State private var mobileNumber = ""
    @State private var email = ""
    @State private var password = ""
    @State private var goToHome = false
    @State private var viewModel = AuthViewModel()

    var body: some View {
        ZStack {
            Color(red: 0, green: 65 / 255, blue: 130 / 255)
                .ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    HStack {
                        Spacer()
                        Image("Logo")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 200)
                        Spacer()
                    }

                    AppTextField(
                        title: "Full Name",
                        placeholder: "enter your full name",
                        text: $fullName
                    )

                    AppTextField(
                        title: "Mobile Number",
                        placeholder: "enter your mobile no.",
                        text: $mobileNumber
                    )

                    AppTextField(
                        title: "E-mail address",
                        placeholder: "enter your email address",
                        text: $email
                    )

                    AppTextField(
                        title: "Password",
                        placeholder: "enter your password",
                        text: $password,
                        isSecure: true
                    )

                    Spacer()
                    
                    PrimaryButton(title: "Sign Up") {
                        Task {
                            let success = await viewModel.signUp(
                                email: email,
                                password: password
                            )

                            if success {
                                UserDefaults.standard.set(
                                    fullName,
                                    forKey: "fullName-\(email)"
                                )
                                UserDefaults.standard.set(
                                    mobileNumber,
                                    forKey: "mobileNumber-\(email)"
                                )
                                goToHome = true
                            }
                        }
                    }

                    if !viewModel.errorMessage.isEmpty {
                        Text(viewModel.errorMessage)
                            .foregroundStyle(.red)
                    }
                }
                .padding(.top, 60)
                .padding(.horizontal, 16)
            }
        }
        .fullScreenCover(isPresented: $goToHome) {
            MainTabView()
        }
    }
}

#Preview {
    SignUpView()
}
