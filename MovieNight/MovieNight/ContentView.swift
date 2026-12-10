import SwiftUI

struct ContentView: View {

    @State private var searchText = ""
    @State private var selectedGenre = "All"
    @State private var movies: [Movie] = []
    @State private var errorMessage = ""
    @State private var watchlist: [Movie] = []

    let service = MovieService()

    let genres = ["All", "Action", "Comedy", "Horror", "Romance", "Drama"]

    var body: some View {
        
        TabView {

        ZStack {
            Color.black
                .ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: 25) {

                    Text("MovieNight 🍿")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.white)

                    Text("Find something good to watch!")
                        .foregroundColor(.gray)

                    // Search bar
                    HStack {
                        TextField("Search movies...", text: $searchText)
                            .padding()
                            .background(Color.white)
                            .cornerRadius(10)

                        Button("Search") {
                            Task {
                                await searchMovies()
                            }
                        }
                        .foregroundColor(.orange)
                    }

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

                                    Task {
                                        await loadGenre(genre)
                                    }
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

                    if !errorMessage.isEmpty {
                        Text(errorMessage)
                            .foregroundColor(.red)
                    }

                    ForEach(movies) { movie in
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
                                    .fontWeight(.bold)

                                Text(movie.release_date)
                                    .foregroundColor(.gray)
                                    .font(.caption)
                            }

                            Spacer()

                            Button {
                                Task {
                                    do {
                                        try await service.saveMovie(movie)
                                        await loadWatchlist()
                                    } catch {
                                        errorMessage = "Could not save movie."
                                    }
                                }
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

                }
                .padding()
            }
        }
        .task {
            await loadMovies()
            await loadWatchlist()
        }
        .tabItem {
            Label("Discover", systemImage: "film")
        }

        WatchlistView()
            .tabItem {
                Label("My Watchlist", systemImage: "heart")
            }
            RandomMovieView()
                .tabItem {
                    Label("Random Picker", systemImage: "dice")
                }
    }
    }

    // Get popular movies
    func loadMovies() async {
        do {
            movies = try await service.getMovies()
            errorMessage = ""
        } catch {
            errorMessage = "Could not load movies."
        }
    }

    // Search movies
    func searchMovies() async {
        do {
            movies = try await service.searchMovies(name: searchText)
            errorMessage = ""
        } catch {
            errorMessage = "Search failed."
        }
    }

    // Get movies by genre
    func loadGenre(_ genre: String) async {

        let genreIDs = [
            "Action": 28,
            "Comedy": 35,
            "Horror": 27,
            "Romance": 10749,
            "Drama": 18
        ]

        do {
            if genre == "All" {
                movies = try await service.getMovies()
            } else if let id = genreIDs[genre] {
                movies = try await service.getMoviesByGenre(id: id)
            }

            errorMessage = ""
        } catch {
            errorMessage = "Could not load this genre."
        }
    }
    func loadWatchlist() async {
        do {
            watchlist = try await service.getWatchlist()
        } catch {
            errorMessage = "Could not load watchlist."
        }
    }
}


#Preview {
    ContentView()
}

