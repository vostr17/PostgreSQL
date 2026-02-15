-- SELECT-запросы
--Задание 2
-- 1. Название и продолжительность самого длинного трека.
SELECT name, duration FROM  track
WHERE duration = (SELECT MAX(duration) FROM track);

--2. Название треков продолжительностью не менее 3,5 минут.
SELECT name, duration FROM track
WHERE duration >= 210;

--3. Названия сборников, вышедших в период с 2018 по 2020 год включительно.
SELECT name FROM collection
WHERE year_collection BETWEEN 2018 AND 2020;

--4. Исполнители, чьё имя состоит из одного слова
SELECT name FROM artist
WHERE name NOT LIKE '% %';

--5. Название треков, в котоых есть слово "мой" или "my".
SELECT name FROM track
WHERE name ~* '\mmy\M' OR name ~* '\mмой\M';



--Задание 3
--1. Количество исполнителей в каждом жанре.
SELECT g.name,
	COUNT(DISTINCT ag.artist_id) AS number_of_artists
FROM genre AS g
JOIN genre_artist AS ag ON g.genre_id = ag.genre_id
GROUP BY g.name
ORDER BY number_of_artists DESC;

--2. Количество треков, вошедших в альбомы 2019-2020 годов.
SELECT COUNT(DISTINCT t.track_id) AS number_of_tracks
FROM albom AS a
JOIN track AS t ON a.albom_id = t.albom_id
WHERE year_albom BETWEEN 2019 AND 2020;

--3. Средняя продолжительность треков в каждом альбоме.
SELECT a.name AS album_title,
	ROUND(AVG(t.duration), 1) AS average_track_duration
FROM albom AS a
JOIN track AS t ON a.albom_id = t.albom_id 
GROUP BY a.name
ORDER BY average_track_duration DESC;

--4. Все исполнители, не выпустившие альбомы в 2020 году.
SELECT ar.name FROM artist AS ar
WHERE ar.artist_id NOT IN (
	SELECT ar.artist_id FROM artist AS ar
	JOIN albom_artist AS aa ON ar.artist_id = aa.artist_id 
	JOIN albom AS a ON aa.albom_id = a.albom_id
	WHERE a.year_albom = 2020
	)
ORDER BY ar.name;

--5. Названия сборников, в которых представлен конкретный исполнитель ("Кино").
SELECT DISTINCT c.name FROM collection AS c
JOIN collection_track AS ct ON c.collection_id = ct.collection_id 
JOIN track AS t ON ct.track_id = t.track_id 
JOIN albom AS a ON t.albom_id = a.albom_id 
JOIN albom_artist AS aa ON a.albom_id = aa.albom_id 
JOIN artist AS ar ON aa.artist_id = ar.artist_id 
WHERE ar.name = 'Кино'
ORDER BY c.name;



--Задание 4
--1. Названия альбомов, в которых представлены исполнители разных жанров.
SELECT a.name AS albom_title, ar.name FROM albom AS a
JOIN albom_artist AS aa ON a.albom_id = aa.albom_id 
JOIN artist AS ar ON aa.artist_id = ar.artist_id 
WHERE ar.artist_id IN (
	SELECT ga.artist_id FROM genre_artist AS ga 
	GROUP  BY ga.artist_id 
	HAVING COUNT(DISTINCT ga.genre_id) > 1
	)
ORDER BY ar.name, a.name; 

--2. Названия треков, не вошедших в сборники.
SELECT t.name FROM track AS t 
WHERE t.track_id NOT IN (
	SELECT DISTINCT track_id FROM collection_track
	)
ORDER BY t.name;

--3. Исполнитель или исполнители, написавшие самый короткий трек.
SELECT ar.name, t.name, t.duration FROM artist AS ar
JOIN albom_artist AS aa ON ar.artist_id = aa.artist_id
JOIN track AS t ON aa.albom_id = t.albom_id
WHERE t.duration = (SELECT MIN(duration) FROM track);

--4. Названия альбома с наименьшим количеством треков.
SELECT a.name AS albom_title,
    COUNT(t.track_id) AS number_of_tracks
FROM albom AS a
JOIN track AS t ON a.albom_id = t.albom_id
GROUP BY a.albom_id, a.name
HAVING
   COUNT(t.track_id) = (
        SELECT COUNT(t2.track_id) FROM albom AS a2
        JOIN track AS t2 ON a2.albom_id = t2.albom_id
        GROUP BY a2.albom_id
        ORDER BY COUNT(t2.track_id) ASC LIMIT 1
    )
ORDER BY a.name;

