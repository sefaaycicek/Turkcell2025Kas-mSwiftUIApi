//
//  MovieScreen.swift
//  Turkcell2025KasımSwiftUIApi
//
//  Created by Sefa Aycicek on 28.11.2025.
//

import SwiftUI

struct MovieScreen: View {
    @StateObject var viewModel = MainViewModel()
    @State private var showAccountDetail = false
    
    var body: some View {
        NavigationStack {
            VStack {
                // Search bar
                TextField("Search movie", text: $viewModel.searchQuery)
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(8)
                    .padding(.horizontal)
                    .textInputAutocapitalization(.never)
                    .disableAutocorrection(true)
                
                if viewModel.isLoading {
                    ProgressView("Loading..")
                        .padding(.top)
                }
                
                if let error = viewModel.errorMessage {
                    Text(error)
                        .foregroundColor(.red)
                        .padding(.horizontal)
                }
                
                ScrollView {
                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())]) {
                        ForEach(viewModel.movies) { movie in
                            MovieCard(movie: movie)
                        }
                    }.padding()
                }
            }.navigationTitle("Film Arşivi")
                .toolbar {
                    ToolbarItemGroup(placement: .topBarTrailing) {
                     
                        Button {
                            showAccountDetail = true
                        } label: {
                            Image(systemName: "sparkles")
                        }
                        
                        Button {
                            showAccountDetail = true
                        } label: {
                            Image(systemName: "sparkles")
                        }
                        
                        Button {
                            showAccountDetail = true
                        } label: {
                            Image(systemName: "sparkles")
                        }
                    }
                }.sheet(isPresented: $showAccountDetail) {
                    Text("daasdasd")
                }.onAppear {
                    Task { await viewModel.searchMovies(query: "start") }
                }.onTapGesture {

                }.onLongPressGesture {
                    
                }
        }
    }
}



#Preview {
    MovieScreen()
}
