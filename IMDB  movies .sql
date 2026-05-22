use project_movie_database;
desc directors;
desc movies;


-- Can you get all data about movies? 
select * from movies;

-- How do you get all data about directors?
select * from directors;

-- Check how many movies are present in IMDB.
Select count(*) as total_movies
from movies;

-- Find these 3 directors: James Cameron ; Luc Besson ; John Woo
select * from directors where name in ('James Cameron',' Luc Besson ', 'John Woo');

-- Find all directors with name starting with S.
select * from directors where name like 's%' ;

-- Count female directors.
select count(*) as female from directors where gender=1 ;

-- Find the name of the 10th first women directors?
select * from directors where gender = 1 order by id limit 1 offset 9 ;

-- What are the 3 most popular movies?
select title,popularity from movies order by popularity desc limit 3;

-- What are the 3 most bankable movies?
select title, revenue from movies order by revenue desc limit 3;

-- What is the most awarded average vote since the January 1st, 2000?
select title ,vote_average from movies where release_date >= '2000-01-01' order by vote_average limit 1;

-- Which movie(s) were directed by Brenda Chapman?
select m.title from movies m
join directors d on m.director_id = d.ID
where d.name = 'Brenda Chapman' ;

-- Which director made the most movies?
select d.Name , count(*) As total_movies
from movies m
join directors d on m.director_id = d.ID
Group by d.ID, d.name 
order by total_movies desc
limit 1;

-- Which director is the most bankable?
select d.name, sum(m.Revenue) as total_revenue
from movies m 
join directors d on m.director_id = d.ID
group by d.name, d.ID
order by total_revenue desc
limit 1;