//
//  HomeView.swift
//  MovieSearch
//
import SwiftUI

struct HomeView: View {
    @StateObject private var vm = SearchViewModel()
    // Accedemos al estado global de autenticación
    @EnvironmentObject var authVM: AuthViewModel
    
    var body: some View {
        NavigationStack {
            ZStack {
                if vm.searchText.isEmpty {
                    // Estado vacío: Pantalla de bienvenida
                    VStack(spacing: 20) {
                        Image(systemName: "magnifyingglass.circle.fill")
                            .font(.system(size: 80))
                            .foregroundStyle(.tint)
                        Text("Busca películas o series")
                            .font(.title3).bold()
                        Text("Escribe el nombre de lo que quieras ver.")
                            .font(.subheadline).foregroundStyle(.secondary)
                    }
                } else {
                    // Resultados de búsqueda con navegación al detalle
                    List(vm.results) { item in
                        NavigationLink(destination: DetailView(item: item, type: .popularMovies)) {
                            MovieRow(item: item)
                        }
                    }
                    .listStyle(.plain)
                }
                
                if vm.isSearching {
                    ProgressView()
                        .padding()
                        .background(.ultraThinMaterial)
                        .cornerRadius(10)
                }
            }
            .navigationTitle("Explorar")
            .searchable(text: $vm.searchText, prompt: "Ej. Inception, Batman...")
            // BOTÓN DE CERRAR SESIÓN
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        authVM.logout()
                    } label: {
                        Image(systemName: "rectangle.portrait.and.arrow.right")
                            .foregroundStyle(.red)
                    }
                }
            }
        }
    }
}
//  Created by Miguel Ponce on 31/03/26.
//

