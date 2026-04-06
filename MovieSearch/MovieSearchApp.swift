//
//  MovieSearchApp.swift
//  MovieSearch
//
//  Created by Miguel Ponce on 31/03/26.
//

import SwiftUI
import SwiftData

@main
struct MovieSearchApp: App {
    @StateObject private var authVM = AuthViewModel()
    
    var body: some Scene {
        WindowGroup {
            if authVM.isAuthenticated {
                ContentView()
                    .environmentObject(authVM) // Inyectamos el VM en la app
            } else {
                LoginView()
                    .environmentObject(authVM) // Inyectamos el VM en el login
            }
        }
        .modelContainer(for: User.self)
    }
}
