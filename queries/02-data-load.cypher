// Importer Movies
LOAD CSV WITH HEADERS FROM 'https://raw.githubusercontent.com/juan-pablocc/moviegraph-neo4j/refs/heads/main/data/movies.csv' AS row
MERGE (m:Movie {movieId: toInteger(row.movieId)})
SET m.title = row.title,
    m.genres = row.genres;

// Importer Ratings
LOAD CSV WITH HEADERS FROM 'https://raw.githubusercontent.com/juan-pablocc/moviegraph-neo4j/refs/heads/main/data/ratings.csv' AS row
MERGE (u:User {userId: toInteger(row.userId)});

// Importer Tags
LOAD CSV WITH HEADERS FROM 'https://raw.githubusercontent.com/juan-pablocc/moviegraph-neo4j/refs/heads/main/data/tags.csv' AS row
MERGE (t:Tag {name: row.tag});

// RATED relationship
LOAD CSV WITH HEADERS FROM 'https://raw.githubusercontent.com/juan-pablocc/moviegraph-neo4j/refs/heads/main/data/ratings.csv' AS row
MATCH (u:User {userId: toInteger(row.userId)})
MATCH(m:Movie  {movieId: toInteger(row.movieId)})
MERGE (u)-[r:RATED]->(m)
SET r.timestamp = toInteger(row.timestamp), 
    r.rating = toFloat(row.rating);

// Tagged relationship
LOAD CSV WITH HEADERS FROM 'https://raw.githubusercontent.com/juan-pablocc/moviegraph-neo4j/refs/heads/main/data/tags.csv' AS row
MATCH (u:User {userId: toInteger(row.userId)})
MATCH(n:Tag  {name: row.tag})
MERGE (u)-[t:TAGGED]->(n)
SET t.timestamp = toInteger(row.timestamp);

// HAS_TAG relationship
LOAD CSV WITH HEADERS FROM 'https://raw.githubusercontent.com/juan-pablocc/moviegraph-neo4j/refs/heads/main/data/tags.csv' AS row
MATCH (m:Movie {movieId: toInteger(row.movieId)})
MATCH(n:Tag  {name: row.tag})
MERGE (m)-[h:HAS_TAG]->(n)