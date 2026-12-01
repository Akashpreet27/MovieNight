
import SwiftUI

struct ContentView: View {

    @State private var searchText = ""
    @State private var selectedGenre = "All"

    let genres = ["All", "Action", "Comedy", "Horror", "Romance", "Drama"]

    let movies = [
        "The Dark Knight",
        "The Hangover",
        "The Conjuring",
        "The Notebook"
    ]

    var body: some View {

        ZStack {
            Color.black
                .ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: 25) {

                    // App name
                    Text("MovieNight 🍿")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.white)

                    Text("Find something good to watch!")
                        .foregroundColor(.gray)

                    // Search bar
                    TextField("Search movies...", text: $searchText)
                        .padding()
                        .background(Color.white)
                        .cornerRadius(10)

                    // Genres
                    Text("Choose a Genre")
                        .font(.title2)
                        .bold()
                        .foregroundColor(.white)

                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack {
                            ForEach(genres, id: \.self) { genre in

                                Button {
                                    selectedGenre = genre
                                } label: {
                                    Text(genre)
                                        .padding()
                                        .background(selectedGenre == genre ? Color.orange : Color.gray)
                                        .foregroundColor(.white)
                                        .cornerRadius(20)
                                }
                            }
                        }
                    }

                    // Movie list
                    Text("Popular Movies")
                        .font(.title2)
                        .bold()
                        .foregroundColor(.white)

                    ForEach(movies.filter {
                        searchText.isEmpty || $0.localizedCaseInsensitiveContains(searchText)
                    }, id: \.self) { movie in

                        HStack {
                            Image(systemName: "film")
                                .font(.largeTitle)
                                .foregroundColor(.orange)

                            Text(movie)
                                .foregroundColor(.white)

                            Spacer()

                            Button {
                                // We will add watchlist later
                            } label: {
                                Image(systemName: "plus.circle")
                                    .foregroundColor(.orange)
                                    .font(.title2)
                            }
                        }
                        .padding()
                        .background(Color.gray.opacity(0.2))
                        .cornerRadius(10)
                    }

                    // Random movie button
                    Button {
                        // We will add random movie picker later
                    } label: {
                        Text("Pick a Random Movie 🎲")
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
        }
    }
}

#Preview {
    ContentView()
}

