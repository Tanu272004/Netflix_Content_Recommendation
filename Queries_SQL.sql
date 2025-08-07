-- Step 1: Create Database
CREATE DATABASE netflix_recommendation;
USE netflix_recommendation;

CREATE TABLE movies (
  movie_id VARCHAR(10) PRIMARY KEY,
  title VARCHAR(255),
  genre VARCHAR(100)
);

CREATE TABLE users (
  user_id VARCHAR(20) PRIMARY KEY
);

CREATE TABLE ratings (
  rating_id INT AUTO_INCREMENT PRIMARY KEY,
  user_id VARCHAR(20),
  movie_id VARCHAR(10),
  rating INT,
  FOREIGN KEY (user_id) REFERENCES users(user_id),
  FOREIGN KEY (movie_id) REFERENCES movies(movie_id)
);
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 9.3/Uploads/users.csv'
INTO TABLE users
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;


--  Top 5 Most Watched Movies (by Number of Ratings)
USE netflix_recommendation;

SELECT 
    m.title,
    COUNT(r.rating) AS total_views
FROM ratings r
JOIN movies m ON r.movie_id = m.movie_id
GROUP BY m.title
ORDER BY total_views DESC
LIMIT 5;

-- Average Rating by Genre

Select m.genre,  Round(avg(r.rating),2) as Average_Rating
from movies m 
join ratings r on m.movie_id = r.movie_id
Group by m.genre
Order by Average_Rating DESC
limit 10;


-- Most Active Users (Top 5)
Select u.user_id, count(r.rating) as Active_Users
from users u
join ratings r on u.user_id = r.user_id
Group by u.user_id
Order by Active_Users DESC
Limit 5;


-- Users Who Rated a Movie 5 Stars More Than 3 Times
Select r.user_id, count(r.rating) as Rated
from ratings r 
where r.rating = 5
group by r.user_id 
Having Rated >  3;


-- Genre-Wise Top Movie (Highest Avg Rating)
Select m.genre, m.title , Round(Avg(r.rating),2) as Highest_Rating
from movies m
join ratings r on m.movie_id = r.movie_id
Group by m.genre , m.title
Order by Highest_Rating DESC;



-- "Show me the most frequently given ratings first."
Select r.rating, count(r.rating) as total_count
from ratings r
group by r.rating
order by total_count DESC ;

-- Rating distribution  
SELECT 
    rating,
    COUNT(*) AS total_count
FROM ratings
GROUP BY rating
ORDER BY rating;

--  User-Movie Interaction Matrix
Select  r.user_id , r.movie_id, r.rating
from ratings r
Order by r.user_id,r.movie_id;

SELECT 
    user_id,
    movie_id,
    rating
FROM ratings
ORDER BY user_id, movie_id;
