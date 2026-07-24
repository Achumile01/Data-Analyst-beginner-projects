use MovieAppDBS;

Create table Genre(
Genre_Id int identity(1,1) primary Key,
GenreName VARCHAR(50) NOT NULL
);

Create table Actor(
Actor_Id int identity(1,2) primary key,
FirstName VARCHAR(50) NOT NULL,
LastName VARCHAR(50) NOT NULL,
Country VARCHAR(100) NOT NULL,
);


create table Movies(
Movie_Id int identity(1,3) primary key,
Title VARCHAR(100) NOT NULL,
ReleaseYear int NOT NULL,
Duration Decimal(2,1) NOT NULL,
Genre_Id int,
Actor_Id int,
FOREIGN KEY(Genre_Id) REFERENCES Genre(Genre_Id),
FOREIGN KEY(Actor_Id) REFERENCES Actor(Actor_Id)
);

CREATE TABLE Rating(
Rating_Id int identity(1,4) primary key,
Reviewer VARCHAR(50),
MovieRating Decimal(2,1),
Movie_Id int,
FOREIGN KEY(Movie_Id) REFERENCES Movies(Movie_Id)

);
