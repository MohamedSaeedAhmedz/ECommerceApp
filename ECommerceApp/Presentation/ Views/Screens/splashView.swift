import SwiftUI

struct SplashView: View {
    @State private var showSignIn = false

    var body: some View {
        if showSignIn == true {
            SignInView()
        } else {
            ZStack {
                Image("Splash Screen")
                    .ignoresSafeArea()
                    .overlay {
                        Image("Logo")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 300)
                    }
            }
            .task {
                try? await Task.sleep(for: .seconds(2))
                showSignIn = true
            }
        }
    }
}

#Preview {
    SplashView()
}
