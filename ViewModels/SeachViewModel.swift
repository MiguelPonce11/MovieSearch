//
//  SeachViewModel.swift
//  MovieSearch
//
import Foundation
internal import Combine

@MainActor
class SearchViewModel: ObservableObject {
    @Published var searchText = ""
    @Published var results: [Media] = []
    @Published var isSearching = false
    
    private let service = MovieService()
    private var cancellables = Set<AnyCancellable>()

    init() {
        $searchText
            .debounce(for: .seconds(0.6), scheduler: RunLoop.main)
            .removeDuplicates()
            .sink { [weak self] text in
                if text.count > 2 {
                    Task { await self?.performSearch(query: text) }
                } else {
                    self?.results = []
                }
            }
            .store(in: &cancellables)
    }

    func performSearch(query: String) async {
        isSearching = true
        do {
            self.results = try await service.fetchContent(from: .search(query: query))
        } catch {
            print("Search error: \(error)")
        }
        isSearching = false
    }
}
//  Created by Miguel Ponce on 31/03/26.
//

