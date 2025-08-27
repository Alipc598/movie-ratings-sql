-- ddl. simple+norm.

-- users
CREATE TABLE IF NOT EXISTS app_user (
  u_id SERIAL PRIMARY KEY,
  name TEXT NOT NULL -- demo only
);

-- movies
CREATE TABLE IF NOT EXISTS movie (
  m_id SERIAL PRIMARY KEY,
  title TEXT NOT NULL,
  year INT CHECK (year BETWEEN 1888 AND 2100)
);

-- genres
CREATE TABLE IF NOT EXISTS genre (
  g_id SERIAL PRIMARY KEY,
  name TEXT UNIQUE NOT NULL
);

-- movie<->genre n:n
CREATE TABLE IF NOT EXISTS movie_genre (
  m_id INT NOT NULL REFERENCES movie(m_id) ON DELETE CASCADE,
  g_id INT NOT NULL REFERENCES genre(g_id) ON DELETE CASCADE,
  PRIMARY KEY (m_id, g_id)
);

-- ratings (1 per user-movie)
CREATE TABLE IF NOT EXISTS rating (
  u_id INT NOT NULL REFERENCES app_user(u_id) ON DELETE CASCADE,
  m_id INT NOT NULL REFERENCES movie(m_id) ON DELETE CASCADE,
  stars SMALLINT NOT NULL CHECK (stars BETWEEN 1 AND 5),
  rated_at DATE NOT NULL,
  PRIMARY KEY (u_id, m_id)
);

-- idx (cheap wins)
CREATE INDEX IF NOT EXISTS idx_rating_movie ON rating(m_id);
CREATE INDEX IF NOT EXISTS idx_rating_user  ON rating(u_id);
CREATE INDEX IF NOT EXISTS idx_movie_year   ON movie(year);
