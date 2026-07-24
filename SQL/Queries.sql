USE MovieAppDBS;

---QUERY TO CHECK INFORMATION IN GENRE TABLE---
SELECT*FROM Genre;

---QUERY TO CHECK INFORMATION IN ACTOR TABLE---
SELECT*FROM Actor;

---QUERY TO CHECK INFORMATION IN MOVIES TABLE---
SELECT*FROM Movies;

---QUERY TO CHECK INFORMATION IN RATINGS TABLE---
SELECT*FROM Rating;

-- Movies per genre --
SELECT
G.GenreName,
COUNT(M.Movie_Id) AS NumberOfMovies
FROM Genre G
LEFT JOIN Movies M
ON G.Genre_Id=M.Genre_Id
GROUP BY G.GenreName;


--SHOW MOVIE and ITS GENRE---
SELECT
M.Title,
G.GenreName
FROM Movies M
JOIN Genre G
ON M.Genre_Id = G.Genre_Id;

---LIST ALL MOVIES ALPHABETICALLY---
SELECT Title
FROM Movies
ORDER BY Title;

---LIST NEWEST MOVIES FIRST---
SELECT Title,ReleaseYear
FROM Movies
ORDER BY ReleaseYear DESC;

---SHOW MOVIES RATING---
SELECT
M.Title,
R.MovieRating
FROM Movies M
JOIN Rating R
ON M.Movie_Id = R.Movie_Id;

---SHOW HIGHEST RATED MOVIE---
SELECT TOP 1
M.Title,
R.MovieRating
FROM Movies M
JOIN Rating R
ON M.Movie_Id = R.Movie_Id
Order by R.MovieRating DESC;

--COUNT MOVIES--
SELECT COUNT(*) AS TotalMovies
FROM Movies;
