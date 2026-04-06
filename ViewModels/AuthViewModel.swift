//
//  AuthViewModel.swift
//  MovieSearch
//
import Foundation
import SwiftUI
import SwiftData
internal import Combine

@MainActor
class AuthViewModel: ObservableObject {
    @Published var isAuthenticated = false
    @Published var authError: String?
    
    func login(email: String, password: String, context: ModelContext) {
        let descriptor = FetchDescriptor<User>(
            predicate: #Predicate { $0.email == email && $0.password == password }
        )
        
        do {
            let users = try context.fetch(descriptor)
            if !users.isEmpty {
                isAuthenticated = true
            } else {
                authError = "Usuario o contraseña incorrectos"
            }
        } catch {
            authError = "Error al acceder a la base de datos"
        }
    }
    
    // Función para crear un usuario de prueba la primera vez
    func createTestUser(context: ModelContext) {
        let testUser = User(email: "admin@accenture.com", password: "123")
        context.insert(testUser)
    }
    
    func logout() {
        self.isAuthenticated = false
        self.authError = nil
    }
}
//  Created by Miguel Ponce on 06/04/26.
//

