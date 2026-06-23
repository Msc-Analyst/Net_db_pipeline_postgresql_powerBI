SELECT title, original_language, vote_average, 
DENSE_RANK() OVER(PARTITION BY original_language order by vote_average desc) as movie_rank
from netdb where vote_count>100 ;



CREATE OR REPLACE VIEW top_movies_by_lang as 

SELECT title, original_language, vote_average, movie_rank from (SELECT title, original_language, vote_average, 
DENSE_RANK() OVER(PARTITION BY original_language order by vote_average desc) as movie_rank

from netdb where vote_count>100 ) as ranked where movie_rank<=3;

select * from top_movies_by_lang;

SELECT title, popularity, vote_count, vote_average 
FROM netdb WHERE vote_count>100 ORDER BY popularity DESC, vote_average desc LIMIT 10;

SELECT count(title), original_language AS total_shows, 
ROUND(AVG(vote_average::NUMERIC),2) AS avg_rating,
SUM(vote_count) as total_votes

FROM netdb GROUP BY original_language 
HAVING count(title)>2 ORDER BY total_votes DESC;

SELECT title, vote_average, vote_count, genre FROM netdb 
WHERE vote_average >=8 AND vote_count BETWEEN 10 AND 100 ORDER BY vote_average DESC;

SELECT title, popularity, vote_average FROM netdb
WHERE popularity>(SELECT AVG(popularity)FROM netdb)
ORDER BY popularity DESC;

SELECT title, vote_average,

CASE
	WHEN vote_average>=8 THEN 'superhit'
	WHEN vote_average>=6 AND vote_average<8 THEN 'average'
	ELSE 'flop'
	END AS movie_status
	FROM netdb
	WHERE vote_count>100
	ORDER BY vote_average DESC LIMIT 15;













	


























