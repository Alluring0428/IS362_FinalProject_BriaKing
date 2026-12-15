CREATE TABLE movies (
    movieId INT PRIMARY KEY,
    imdb_id VARCHAR(15) NOT NULL,
    clean_title VARCHAR(255) NOT NULL,
    release_year INT,
    Rated VARCHAR(20)
);

CREATE TABLE genres (
    genre_id INT PRIMARY KEY,
    genre_name VARCHAR(50) UNIQUE NOT NULL
);

CREATE TABLE movie_genres (
    movieId INT,
    genre_id INT,
    PRIMARY KEY (movieId, genre_id),
    FOREIGN KEY (movieId) REFERENCES movies(movieId),
    FOREIGN KEY (genre_id) REFERENCES genres(genre_id)
);

CREATE TABLE critic_reviews (
    movieId INT PRIMARY KEY,
    metascore_num FLOAT,
    rt_critic_score FLOAT,
    critic_score_100 FLOAT,
    FOREIGN KEY (movieId) REFERENCES movies(movieId)
);

CREATE TABLE audience_ratings (
    movieId INT PRIMARY KEY,
    audience_avg_5 FLOAT,
    audience_rating_count INT,
    audience_score_100 FLOAT,
    FOREIGN KEY (movieId) REFERENCES movies(movieId)
);
