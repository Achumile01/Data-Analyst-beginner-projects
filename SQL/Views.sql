
--A View is a saved SQL query that behaves like a virtual table. It simplifies complex queries and is useful for reporting---
--VIEW FOR MOVIE DETAILS--
CREATE VIEW vw_MovieDetails AS
SELECT
    M.Movie_Id,
    M.Title,
    M.ReleaseYear,
    M.Duration,
    G.GenreName,
    A.FirstName + ' ' + A.LastName AS MainActor
FROM Movies M
JOIN Genre G
    ON M.Genre_Id = G.Genre_Id
JOIN Actor A
    ON M.Actor_Id = A.Actor_Id;

SELECT * FROM vw_MovieDetails;

---VIEW FOR MOVIE RATINGS--
    CREATE VIEW vw_MovieRatings AS
SELECT
    M.Title,
    R.MovieRating,
    R.Reviewer
FROM Movies M
JOIN Rating R
    ON M.Movie_Id = R.Movie_Id;

SELECT*FROM vw_MovieRatings;
