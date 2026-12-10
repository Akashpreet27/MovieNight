//
//  WatchlistView.swift
//  MovieNight
//
//  Created by Akashpreet Kaur.
//

import SwiftUI

struct WatchlistView: View {

    @State private var watchlist: [Movie] = []

    let service = MovieService()

    var body: some View {

        ZStack {
            Color.black
                .ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: 20) {

                    Text("My Watchlist ❤️")
                        .font(.largeTitle)
                        .bold()
                        .foregroundColor(.white)

                    if watchlist.isEmpty {
                        Text("Your watchlist is empty.")
                            .foregroundColor(.gray)
                    }

                    ForEach(watchlist) { movie in
                        HStack {
                            AsyncImage(url: URL(string: "https://image.tmdb.org/t/p/w200\(movie.poster_path ?? "")")) { image in
                                image
                                    .resizable()
                                    .scaledToFill()
                            } placeholder: {
                                Image(systemName: "film")
                                    .foregroundColor(.orange)
                            }
                            .frame(width: 80, height: 110)
                            .cornerRadius(8)

                            VStack(alignment: .leading) {
                                Text(movie.title)
                                    .foregroundColor(.white)
                                    .bold()

                                Text(movie.release_date)
                                    .foregroundColor(.gray)
                                    .font(.caption)
                            }

                            Spacer()

                            Button {
                                Task {
                                    try? await service.removeMovie(id: movie.id)
                                    await loadWatchlist()
                                }
                            } label: {
                                Image(systemName: "trash")
                                    .foregroundColor(.red)
                            }
                        }
                        .padding()
                        .background(Color.gray.opacity(0.2))
                        .cornerRadius(10)
                    }
                }
                .padding()
            }
        }
        .task {
            await loadWatchlist()
        }
    }

    func loadWatchlist() async {
        do {
            watchlist = try await service.getWatchlist()
        } catch {
            print("Could not load watchlist")
        }
    }
}

#Preview {
    WatchlistView()
}
