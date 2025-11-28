//
//  MainViewModel.swift
//  Turkcell2025KasımSwiftUIApi
//
//  Created by Sefa Aycicek on 28.11.2025.
//

import Foundation
import Combine

@MainActor
final class MainViewModel: BaseViewModel {
    private let apiService : ApiServiceProtocol
    
    @Published var searchQuery : String = ""
    
    @Published var movies: [MovieUIModel] = []
    @Published var errorMessage : String? = nil
    
    init(apiService: ApiServiceProtocol = ApiService()) {
        self.apiService = apiService
        super.init()
        bindSearchQuery()
    }
    
    private func bindSearchQuery() {
        $searchQuery
            .debounce(for: .milliseconds(600), scheduler: RunLoop.main)
            .removeDuplicates()
            .sink { text in
                guard !text.isEmpty else {
                    return
                }
                Task { await self.searchMovies(query: text) }
            }
            .store(in: &cancellable)
    }
    
    
    func searchMovies(query : String) async {
        isLoading = true
        errorMessage = nil
        
        do {
            let response =  try await apiService.searchMovies(searchTerm: query).async()
            movies = response?.result?.map { MovieUIModel(model: $0) } ?? []
            
            if movies.isEmpty {
                errorMessage = "No results for \(query)"
            }
        } catch {
            errorMessage = error.localizedDescription
            movies = []
        }
        
        isLoading = false
    }
}
