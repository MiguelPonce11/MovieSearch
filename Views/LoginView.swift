//
//  LoginView.swift
//  MovieSearch
//
import SwiftUI
import SwiftData

struct LoginView: View {
    @State private var email = ""
    @State private var password = ""
    @Environment(\.modelContext) private var context
    @EnvironmentObject var authVM: AuthViewModel

    var body: some View {
        VStack(spacing: 25) {
            Image(systemName: "lock.shield.fill")
                .font(.system(size: 80))
                .foregroundStyle(.tint)
            
            Text("MovieSearch Login")
                .font(.largeTitle).bold()

            VStack(spacing: 15) {
                TextField("Email", text: $email)
                    .textFieldStyle(.roundedBorder)
                    .autocapitalization(.none)
                
                SecureField("Contraseña", text: $password)
                    .textFieldStyle(.roundedBorder)
            }
            .padding(.horizontal)

            if let error = authVM.authError {
                Text(error).foregroundColor(.red).font(.caption)
            }

            Button("Entrar") {
                authVM.login(email: email, password: password, context: context)
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
            
            Button("Crear usuario de prueba") {
                authVM.createTestUser(context: context)
            }
            .font(.caption)
        }
    }
}
//  Created by Miguel Ponce on 06/04/26.
//

