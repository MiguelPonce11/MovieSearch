//
//  MovieListView.swift
//  MovieSearch
//
import SwiftUI

struct MovieListView: View {
    @StateObject private var vm: MovieViewModel
    
    init(type: MovieService.Endpoint) {
        // Inicializamos el ViewModel con el tipo de contenido (Movies o TV)
        _vm = StateObject(wrappedValue: MovieViewModel(type: type))
    }
    
    var body: some View {
        NavigationStack {
            Group {
                if vm.isLoading {
                    ProgressView("Cargando...")
                } else if let error = vm.errorMessage {
                    VStack(spacing: 15) {
                        Image(systemName: "exclamationmark.triangle").font(.largeTitle)
                        Text(error)
                        Button("Reintentar") { Task { await vm.loadContent() } }
                            .buttonStyle(.borderedProminent)
                    }
                } else {
                    List(vm.items) { item in
                        // Navegación al detalle pasando el item y el tipo
                        NavigationLink(destination: DetailView(item: item, type: vm.type)) {
                            MovieRow(item: item)
                        }
                    }
                    .listStyle(.plain)
                    .refreshable { await vm.loadContent() }
                }
            }
            .navigationTitle(vm.type == .popularMovies ? "Cine Popular" : "Series de TV")
            .task { await vm.loadContent() }
        }
    }
}

// MARK: - MovieRow Component
// Se define aquí para asegurar que MovieListView lo encuentre siempre
struct MovieRow: View {
    let item: Media
    
    var body: some View {
        HStack(spacing: 15) {
            AsyncImage(url: item.posterURL) { image in
                image.resizable().scaledToFill()
            } placeholder: {
                ZStack {
                    Color.gray.opacity(0.1)
                    Image(systemName: "film").foregroundStyle(.secondary)
                }
            }
            .frame(width: 70, height: 100)
            .clipShape(RoundedRectangle(cornerRadius: 10))

            VStack(alignment: .leading, spacing: 5) {
                Text(item.displayName)
                    .font(.headline)
                    .lineLimit(1)
                
                if item.voteAverage > 0 {
                    Label("\(item.voteAverage, specifier: "%.1f")", systemImage: "star.fill")
                        .font(.caption)
                        .foregroundStyle(.yellow)
                }
                
                Text(item.overview)
                    .font(.caption)
                    .foregroundStyle(.secondary)
                    .lineLimit(3)
            }
        }
        .padding(.vertical, 5)
    }
}
//  Created by Miguel Ponce on 31/03/26.
//

