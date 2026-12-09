import SwiftUI
import FirebaseAuth

struct AccountView: View {
    @State private var fullName = ""
    @State private var mobileNumber = ""
    @State private var address = ""

    var email: String {
        Auth.auth().currentUser?.email ?? ""
    }

    var firstName: String {
        fullName.split(separator: " ").first.map(String.init) ?? ""
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Image("Logo2")

                VStack(alignment: .leading, spacing: 4) {
                    Text("Welcome, \(firstName)")
                        .font(.title3)
                        .fontWeight(.bold)
                        .foregroundStyle(
                            Color(red: 0, green: 65 / 255, blue: 130 / 255)
                        )

                    Text(email)
                        .font(.subheadline)
                        .foregroundStyle(.gray)
                }

                accountField(title: "Your full name", text: $fullName)

                accountField(title: "Your E-mail", text: .constant(email))

                VStack(alignment: .leading, spacing: 8) {
                    Text("Your password")
                        .font(.headline)
                        .foregroundStyle(
                            Color(red: 0, green: 65 / 255, blue: 130 / 255)
                        )

                    HStack {
                        Text("********************")
                            .foregroundStyle(
                                Color(red: 0, green: 65 / 255, blue: 130 / 255)
                            )

                        Spacer()

                        Image(systemName: "pencil.line")
                            .foregroundStyle(
                                Color(red: 0, green: 65 / 255, blue: 130 / 255)
                            )
                    }
                    .padding()
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Color.gray.opacity(0.4), lineWidth: 1)
                    )
                }

                accountField(title: "Your mobile number", text: $mobileNumber)

                accountField(title: "Your Address", text: $address)
            }
            .padding(.horizontal, 16)
        }
        .onAppear {
            fullName = UserDefaults.standard.string(forKey: "fullName-\(email)") ?? ""
            mobileNumber = UserDefaults.standard.string(forKey: "mobileNumber-\(email)") ?? ""
            address = UserDefaults.standard.string(forKey: "address-\(email)") ?? ""
        }
        .onChange(of: fullName) { _, newValue in
            UserDefaults.standard.set(newValue, forKey: "fullName-\(email)")
        }
        .onChange(of: mobileNumber) { _, newValue in
            UserDefaults.standard.set(newValue, forKey: "mobileNumber-\(email)")
        }
        .onChange(of: address) { _, newValue in
            UserDefaults.standard.set(newValue, forKey: "address-\(email)")
        }
    }

    func accountField(title: String, text: Binding<String>) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.headline)
                .foregroundStyle(
                    Color(red: 0, green: 65 / 255, blue: 130 / 255)
                )

            HStack {
                TextField(title, text: text)
                    .foregroundStyle(
                        Color(red: 0, green: 65 / 255, blue: 130 / 255)
                    )

                Image(systemName: "pencil.line")
                    .foregroundStyle(
                        Color(red: 0, green: 65 / 255, blue: 130 / 255)
                    )
            }
            .padding()
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color.gray.opacity(0.4), lineWidth: 1)
            )
        }
    }
}

#Preview {
    AccountView()
}
