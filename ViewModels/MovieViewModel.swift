//
//  MovieViewModel.swift
//  MovieSearch
//
import Foundation
internal import Combine

@MainActor
class MovieViewModel: ObservableObject {
    @Published var items: [Media] = []
    @Published var isLoading = false
    @Published var errorMessage: String? = nil // Asegúrate de que se llame exactamente así
    
    private let service = MovieService()
    let type: MovieService.Endpoint
    
    init(type: MovieService.Endpoint) {
        self.type = type
    }
    
    func loadContent() async {
        isLoading = true
        errorMessage = nil
        do {
            self.items = try await service.fetchContent(from: type)
        } catch {
            self.errorMessage = "No se pudo conectar con el servidor"
        }
        isLoading = false
    }
}
//  Created by Miguel Ponce on 31/03/26.
//

