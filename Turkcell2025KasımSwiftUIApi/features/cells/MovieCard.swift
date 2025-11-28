//
//  MovieCard.swift
//  Turkcell2025KasımSwiftUIApi
//
//  Created by Sefa Aycicek on 28.11.2025.
//

import SwiftUI

struct MovieCard: View {
    let movie: MovieUIModel
    
    var body: some View {
        VStack(alignment: .leading) {
            //AsyncImage(url: movie.imageUri)
            AsyncImage(url: movie.imageUri) { phase in
                switch phase {
                case .empty:
                    ZStack {
                        Color.gray.opacity(0.2)
                        ProgressView()
                    }
                case .success(let image):
                        image.resizable()
                        .scaledToFill()
                case .failure:
                    ZStack {
                        Color.red.opacity(0.2)
                    }
                @unknown default:
                    Color.red.opacity(0.2)
                }
            }.clipShape(RoundedRectangle(cornerRadius: 12))
            
            Text(movie.title)
                .font(.headline)
                .lineLimit(2)
            
            Text("\(movie.year)")
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
    }
}

#Preview {
    MovieCard(movie:
                MovieUIModel(title: "Habamam",
                             year: "1900",
                             poster: "https://m.media-amazon.com/images/M/MV5BMjE0NGIwM2EtZjQxZi00ZTE5LWExN2MtNDBlMjY1ZmZkYjU3XkEyXkFqcGdeQXVyNjMwNzk3Mjk@._V1_SX300.jpg"))
}
