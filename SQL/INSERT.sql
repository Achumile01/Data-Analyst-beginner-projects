USE MovieAppDBS;

---HERE WE ARE GOING TO BE INSERTING NAMES OF THE GENRES---
INSERT INTO Genre (GenreName) VALUES 
('Action'),
('Drama'),
('Comedy'),
('Thriller'),
('SCI-FI'),
('Horror');

---HERE WE ARE GOING TO ADD ACTOR NAMES AND THEIR COUNTRY--
INSERT INTO Actor (FirstName,LastName,Country) Values
('Keanu','Reeves','Canada'),
('Tom','Cruise','USA'),
('Braddly','Cooper','USA'),
('Tom','Hanks','USA'),
('Dwayne','Johnson','USA'),
('Tom','Holland','England'),
('Troye','Sivan','South Africa'),
('Robert','Downey JR','USA'),
('Ryan','Reynolds','Canada'),
('Leonardo','DiCaprio','USA');

INSERT INTO Movies (Title,ReleaseYear,Duration,Genre_Id,Actor_Id) Values
('John Wick',2023,169,1,1),
('Forrest Gump',1994,145,2,7),
('Inception',2010,130,5,19),
('Mission Impossible',2011,140,1,3),
('The Hangover',2009,155,3,5),
('SPUD',2010,148,3,13),
('Ironman',2008,154,1,15),
('Deadpool',2016,156,1,17),
('Spider-Man',2021,146,1,11),
('Jumanji',2017,120,3,9);

INSERT INTO Rating (Reviewer,MovieRating,Movie_Id) Values
('IMDb',9.8,4),
('IMDb',7.6,7),
('IMDb',8.2,10),
('IMDb',8.5,13),
('IMDb',9.2,16),
('IMDb',9.1,19),
('IMDb',9.3,22),
('IMDb',9.5,25),
('IMDb',9.5,28),
('IMDb',9.5,31);
