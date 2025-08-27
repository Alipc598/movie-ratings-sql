\encoding UTF8
SET client_encoding = 'UTF8';

-- load csv -> tables. run from repo root.
TRUNCATE movie_genre, rating, genre, movie, app_user RESTART IDENTITY;

\copy app_user(u_id,name) FROM 'data/build/users.csv' WITH (FORMAT csv, HEADER true)
\copy movie(m_id,title,year) FROM 'data/build/movies.csv' WITH (FORMAT csv, HEADER true)
\copy genre(g_id,name) FROM 'data/build/genres.csv' WITH (FORMAT csv, HEADER true)
\copy movie_genre(m_id,g_id) FROM 'data/build/movie_genre.csv' WITH (FORMAT csv, HEADER true)
\copy rating(u_id,m_id,stars,rated_at) FROM 'data/build/ratings.csv' WITH (FORMAT csv, HEADER true)