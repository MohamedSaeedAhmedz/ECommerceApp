//
//  ECommerceAppApp.swift
//  ECommerceApp
//
//  Created by MoSaiedz 🔥 on 06/12/2026.
//

import SwiftUI
import FirebaseCore

@main
struct ECommerceAppApp: App {
    init() {
        FirebaseApp.configure()
    }

    var body: some Scene {
        WindowGroup {
            SplashView()
        }
    }
}
