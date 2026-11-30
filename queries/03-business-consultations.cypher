// 01 - TOP 10 HIGHEST-RATED FILMS
MATCH (m:Movie)<-[r:RATED]-(:User)
RETURN m.title AS Movies, count(r) AS total_rateds
ORDER BY total_rateds DESC
LIMIT 10;

//02 - TOP 10 FILMS WITH THE BEST AVERAGES
MATCH (m:Movie)<-[r:RATED]-(:User)
WITH m.title AS Movies, round(avg(r.rating), 2) AS avg_rateds, count(r) AS total_rateds
WHERE total_rateds >= 100
RETURN Movies, avg_rateds
ORDER BY avg_rateds DESC
LIMIT 10;

// 03 - TOP 10 MOST ACTIVE USERS
MATCH (m:Movie)<-[r:RATED]-(u:User)
RETURN u.userId AS User, count(r) AS total
ORDER BY total DESC
LIMIT 10;

// 04 - MOST RATED MOVIE GENRES
MATCH (m:Movie)
UNWIND split(m.genres, '|') AS genre
RETURN genre, count(genre) AS total
ORDER BY total DESC
LIMIT 10;

// 05 - TOP 10 MOST RATED GENRES
MATCH (m:Movie)<-[r:RATED]-(:User)
UNWIND split(m.genres, '|') AS genres
RETURN genres, count(genres) AS total_genres
ORDER BY total_genres DESC
LIMIT 10;

// 06 - BEST RATED MOVIES BY GENRE
MATCH (m:Movie)<-[r:RATED]-(:User)
UNWIND split(m.genres, '|') AS Genres
WITH DISTINCT Genres
CALL (Genres) {
  MATCH (m:Movie)<-[r:RATED]-(:User)
  WHERE Genres IN split(m.genres, "|")
  WITH m.title AS movies, round(avg(r.rating), 2) AS AVG_rating, count(r) AS Total_ratings
  WHERE Total_ratings > 100
  ORDER BY AVG_rating DESC
  LIMIT 10
  RETURN movies, Total_ratings, AVG_rating
}
RETURN Genres, movies, Total_ratings, AVG_rating;

// 07 - MOST USED TAGS BY USERS
MATCH (u:User)-[t:TAGGED]->(tag:Tag)
RETURN tag.name AS Tags, count(t) AS Total
ORDER BY Total DESC
LIMIT 10;

// 08 - MOVIES WITH THE MOST TAGS
MATCH (m:Movie)-[h:HAS_TAG]->(tag:Tag)
RETURN m.title AS title, count(h) AS Total
ORDER BY Total DESC
LIMIT 10;