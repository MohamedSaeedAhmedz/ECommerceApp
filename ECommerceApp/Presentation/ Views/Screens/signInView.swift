import SwiftUI

struct SignInView: View {
    @State private var email = ""
    @State private var password = ""
    @State private var goToHome : Bool = false
    @State private var viewModel = AuthViewModel()
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color(red: 0, green: 65/255, blue: 130/255)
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
                        
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Welcome Back To Route")
                                .foregroundStyle(Color.white)
                                .font(.title2)
                                .fontWeight(.bold)
                            
                            Text("Please sign in with your mail")
                                .foregroundStyle(Color.white)
                                .font(.subheadline)
                        }
                        .padding(.top, 32)
                        
                        AppTextField(title: "Email", placeholder: "enter your name", text: $email)
                            .padding(.top, 16)
                        
                        
                        
                        AppTextField(title: "Password", placeholder: "enter your password", text: $password, isSecure: true)
                            .padding(.top, 8)
                        
                        HStack {
                            Spacer()
                            Text("Forgot password")
                                .foregroundStyle(Color.white)
                        }
                        
                        PrimaryButton(title: "Login") {
                            Task {
                                let success = await viewModel.signIn(email: email, password: password)
                                if success {
                                    goToHome = true
                                }
                            }
                        }
                        .padding(.top, 16)
                        if !viewModel.errorMessage.isEmpty {
                            Text(viewModel.errorMessage)
                                .foregroundStyle(Color.white)
                        }
                        
                        
                        
                        NavigationLink("Don’t have an account? Create Account", destination: SignUpView())
                            .foregroundStyle(Color.white)
                            .frame(maxWidth: .infinity,alignment: .center)
                      
                        Spacer()
                    }
                    .padding(.top, 60)
                    .padding(.horizontal, 16)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .fullScreenCover(isPresented: $goToHome) {
                        MainTabView()
                    }
                    
                }
                
                
            }
        }
    }
}
#Preview {
    SignInView()
}
