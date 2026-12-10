//
//  RandomMoviewView.swift
//  MovieNight
//
//  Created by Akashpreet Kaur.
//

import SwiftUI

struct RandomMovieView: View {

    @State private var movies: [Movie] = []
    @State private var selectedMovie: Movie?

    let service = MovieService()

    var body: some View {

        ZStack {
            Color.black
                .ignoresSafeArea()

            VStack(spacing: 25) {

                VStack(spacing: 0) {
                    Text("Random Movie")
                    Text("Picker 🎲")
                }
                .font(.largeTitle)
                .bold()
                .foregroundColor(.white)

                Text("Can't decide what to watch?")
                    .foregroundColor(.gray)

                if let movie = selectedMovie {

                    AsyncImage(url: URL(string: "https://image.tmdb.org/t/p/w300\(movie.poster_path ?? "")")) { image in
                        image
                            .resizable()
                            .scaledToFit()
                    } placeholder: {
                        Image(systemName: "film")
                            .foregroundColor(.orange)
                    }
                    .frame(height: 250)

                    Text(movie.title)
                        .font(.title2)
                        .bold()
                        .foregroundColor(.white)

                } else {
                    Text("Your movie will appear here!")
                        .foregroundColor(.gray)
                }

                Button {
                    selectedMovie = movies.randomElement()
                } label: {
                    Text("Pick a Movie 🎲")
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.orange)
                        .cornerRadius(12)
                }
            }
            .padding()
        }
        .task {
            await loadMovies()
        }
    }

    func loadMovies() async {
        do {
            movies = try await service.getMovies()
        } catch {
            print("Could not load movies")
        }
    }
}

#Preview {
    RandomMovieView()
}
