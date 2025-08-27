-- 1) Top 10 movies by avg rating (min 50 ratings)
WITH agg AS (
  SELECT m.m_id, m.title, AVG(r.stars)::numeric(3,2) AS avg_stars, COUNT(*) AS cnt
  FROM rating r JOIN movie m ON m.m_id = r.m_id
  GROUP BY m.m_id, m.title
)
SELECT * FROM agg WHERE cnt >= 50 ORDER BY avg_stars DESC, cnt DESC, title ASC LIMIT 10;

-- 2) Active users (>= 200 ratings)
SELECT u.u_id, u.name, COUNT(*) AS ratings
FROM rating r JOIN app_user u ON u.u_id = r.u_id
GROUP BY u.u_id, u.name
HAVING COUNT(*) >= 200
ORDER BY ratings DESC;

-- 3) Rating distribution by genre
WITH rg AS (
  SELECT g.name AS genre, r.stars, COUNT(*) AS n
  FROM rating r
  JOIN movie_genre mg ON mg.m_id = r.m_id
  JOIN genre g ON g.g_id = mg.g_id
  GROUP BY g.name, r.stars
)
SELECT genre, stars, n
FROM rg
ORDER BY genre, stars;

-- 4) Yearly trend of avg ratings (>=50 samp)
SELECT m.year, AVG(r.stars)::numeric(3,2) AS avg_stars, COUNT(*) AS n
FROM rating r JOIN movie m ON m.m_id = r.m_id
GROUP BY m.year
HAVING COUNT(*) >= 50
ORDER BY m.year;

-- 5) Window fn: rank movies by year (min 20 ratings)
WITH agg AS (
  SELECT m.m_id, m.title, m.year, AVG(r.stars) AS avg_stars, COUNT(*) AS cnt
  FROM rating r JOIN movie m ON m.m_id = r.m_id
  GROUP BY m.m_id, m.title, m.year
), filt AS (
  SELECT *, RANK() OVER (PARTITION BY year ORDER BY avg_stars DESC, cnt DESC, title) AS rk
  FROM agg WHERE cnt >= 20
)
SELECT year, rk, title, ROUND(avg_stars::numeric,2) AS avg_stars, cnt
FROM filt WHERE rk <= 5
ORDER BY year, rk;