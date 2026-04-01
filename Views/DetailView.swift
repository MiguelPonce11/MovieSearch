//
//  DetailView.swift
//  MovieSearch
//
import SwiftUI

struct DetailView: View {
    let item: Media
    let type: MovieService.Endpoint
    @State private var director: String = "Cargando..."
    @State private var actors: [String] = []
    private let service = MovieService()

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                AsyncImage(url: item.posterURL) { image in
                    image.resizable().scaledToFill()
                } placeholder: { Color.gray.opacity(0.3) }
                .frame(maxWidth: .infinity)
                .frame(height: 400)
                .clipped()
                
                VStack(alignment: .leading, spacing: 15) {
                    HStack {
                        Text(item.displayName).font(.title).bold()
                        Spacer()
                        Label("\(item.voteAverage, specifier: "%.1f")", systemImage: "star.fill")
                            .foregroundStyle(.yellow).bold()
                    }
                    
                    Text("Narrativa").font(.headline)
                    Text(item.overview).foregroundStyle(.secondary)
                    
                    Divider()
                    
                    VStack(alignment: .leading, spacing: 8) {
                        // CORRECCIÓN PARA iOS 26.0 (Cita: image_686e3e.jpg)
                        Text("Director: \(director)").bold()
                        Text("Actores principales:").bold()
                        Text(actors.joined(separator: ", ")).foregroundStyle(.secondary)
                    }
                }
                .padding()
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .task {
            if let result = try? await service.fetchCredits(for: item.id, type: type) {
                self.director = result.director
                self.actors = result.actors
            }
        }
    }
}
//  Created by Miguel Ponce on 31/03/26.
//

