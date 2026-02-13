-- Таблица жанров песен
CREATE TABLE IF NOT EXISTS genre (
	genre_id SERIAL PRIMARY KEY,
	name VARCHAR(100) NOT NULL UNIQUE 
);

-- Таблица исполнителей
CREATE TABLE IF NOT EXISTS artist ( 
	artist_id SERIAL PRIMARY KEY,
	name VARCHAR(100) NOT NULL UNIQUE
);

-- Таблица связи исполнителя и жанра
CREATE TABLE IF NOT EXISTS genre_artist (
	genre_id INTEGER REFERENCES genre(genre_id),
	artist_id INTEGER REFERENCES artist(artist_id),
	CONSTRAINT pk_genre_artist PRIMARY KEY (genre_id, artist_id)
);

-- Таблица альбомов
CREATE TABLE IF NOT EXISTS albom ( 
	albom_id SERIAL PRIMARY KEY,
	name VARCHAR(100) NOT NULL UNIQUE,
	year_albom SMALLINT CHECK(year_albom > 1990 AND year_albom < 2026)
);

-- Таблица связи альбома и исполнителя
CREATE TABLE IF NOT EXISTS albom_artist (
	albom_id INTEGER REFERENCES albom(albom_id),
	artist_id INTEGER REFERENCES artist(artist_id),
	CONSTRAINT pk_albom_artist PRIMARY KEY (albom_id, artist_id)
);

-- Таблица треков
CREATE TABLE IF NOT EXISTS track ( 
	track_id SERIAL PRIMARY KEY,
	name VARCHAR(100) NOT NULL,
	duration INTEGER CHECK (duration > 0 AND duration <600),
	albom_id INTEGER REFERENCES albom(albom_id)
);

-- Таблица коллекций
CREATE TABLE IF NOT EXISTS collection ( 
	collection_id SERIAL PRIMARY KEY,
	name VARCHAR(100) NOT NULL,
	year_collection SMALLINT CHECK(year_collection > 1990 AND year_collection < 2026)
);

-- Таблица связи трека и коллекции 
CREATE TABLE IF NOT EXISTS collection_track (
	collection_id INTEGER REFERENCES collection(collection_id),
	track_id INTEGER REFERENCES track(track_id),
	CONSTRAINT pk_collection_track PRIMARY KEY (collection_id, track_id)
);

