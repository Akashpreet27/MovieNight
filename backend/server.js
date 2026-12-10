const express = require("express");
const db = require("./database");
const dotenv = require("dotenv");

dotenv.config();

const app = express();
app.use(express.json());

app.get("/", (req, res) => {
    res.send("MovieNight Server is Running!");
});

// Get popular movies from TMDB
app.get("/movies", async (req, res) => {
    try {
        const response = await fetch(
            "https://api.themoviedb.org/3/movie/popular?api_key=" + process.env.TMDB_API_KEY
        );

        const data = await response.json();

        res.json(data.results);
    } catch (error) {
        res.status(500).send("Something went wrong");
    }
});

// Get movies by genre
app.get("/genre", async (req, res) => {
    try {
        const genreId = req.query.id;

        const response = await fetch(
            "https://api.themoviedb.org/3/discover/movie?api_key=" +
            process.env.TMDB_API_KEY +
            "&with_genres=" + genreId
        );

        const data = await response.json();

        res.json(data.results);
    } catch (error) {
        res.status(500).send("Something went wrong");
    }
});

// Search for movies
app.get("/search", async (req, res) => {
    try {
        const movieName = req.query.name;

        const response = await fetch(
            "https://api.themoviedb.org/3/search/movie?api_key=" +
            process.env.TMDB_API_KEY +
            "&query=" + encodeURIComponent(movieName)
        );

        const data = await response.json();

        res.json(data.results);
    } catch (error) {
        res.status(500).send("Something went wrong");
    }
});

// Get saved movies
app.get("/watchlist", (req, res) => {
    const movies = db.prepare("SELECT * FROM watchlist").all();
    res.json(movies);
});

// Save a movie
app.post("/watchlist", (req, res) => {
    const movie = req.body;

    db.prepare(`
        INSERT OR REPLACE INTO watchlist
        (id, title, overview, poster_path, release_date)
        VALUES (?, ?, ?, ?, ?)
    `).run(
        movie.id,
        movie.title,
        movie.overview,
        movie.poster_path,
        movie.release_date
    );

    res.send("Movie saved!");
});

// Remove a movie
app.delete("/watchlist/:id", (req, res) => {
    db.prepare("DELETE FROM watchlist WHERE id = ?")
        .run(req.params.id);

    res.send("Movie removed!");
});

app.listen(3000, () => {
    console.log("Server is running on port 3000");
});