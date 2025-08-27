# read ml-100k; emit csv for schema. comments short.
import csv, os, time

SRC = os.path.join("data", "ml-100k")
OUT = os.path.join("data", "build")
os.makedirs(OUT, exist_ok=True)

GENRES = [
    "unknown","Action","Adventure","Animation","Children's","Comedy","Crime",
    "Documentary","Drama","Fantasy","Film-Noir","Horror","Musical","Mystery",
    "Romance","Sci-Fi","Thriller","War","Western"
]

users = set()
movies = {}  # mid -> (title, year, flags[19])
genres = list(enumerate(GENRES, start=1))
g_index = {name: gid for gid, name in genres}

# movies meta
with open(os.path.join(SRC, "u.item"), encoding="ISO-8859-1") as f:
    for line in f:
        parts = line.strip().split("|")
        mid = int(parts[0])
        title = parts[1]
        rel = parts[2]
        year = int(rel[-4:]) if rel and rel[-4:].isdigit() else 1990
        flags = list(map(int, parts[5:5+19]))
        movies[mid] = (title, year, flags)

# ratings
ratings = []
with open(os.path.join(SRC, "u.data"), encoding="utf-8") as f:
    for line in f:
        u, m, r, ts = line.strip().split("\t")
        uid = int(u); mid = int(m); stars = int(r)
        dt = time.strftime("%Y-%m-%d", time.gmtime(int(ts)))
        users.add(uid)
        ratings.append((uid, mid, stars, dt))

# users.csv
with open(os.path.join(OUT, "users.csv"), "w", newline="", encoding="utf-8") as f:
    w = csv.writer(f); w.writerow(["u_id","name"])
    for uid in sorted(users): w.writerow([uid, f"User {uid}"])

# movies.csv
with open(os.path.join(OUT, "movies.csv"), "w", newline="", encoding="utf-8") as f:
    w = csv.writer(f); w.writerow(["m_id","title","year"])
    for mid in sorted(movies):
        title, year, _ = movies[mid]; w.writerow([mid, title, year])

# genres.csv
with open(os.path.join(OUT, "genres.csv"), "w", newline="", encoding="utf-8") as f:
    w = csv.writer(f); w.writerow(["g_id","name"])
    for gid, name in genres: w.writerow([gid, name])

# movie_genre.csv
with open(os.path.join(OUT, "movie_genre.csv"), "w", newline="", encoding="utf-8") as f:
    w = csv.writer(f); w.writerow(["m_id","g_id"])
    for mid, (_, _, flags) in movies.items():
        for i, flag in enumerate(flags):
            if flag == 1: w.writerow([mid, i+1])

# ratings.csv
with open(os.path.join(OUT, "ratings.csv"), "w", newline="", encoding="utf-8") as f:
    w = csv.writer(f); w.writerow(["u_id","m_id","stars","rated_at"])
    w.writerows(ratings)
