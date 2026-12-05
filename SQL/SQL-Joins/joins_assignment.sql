-- SQL Joins Assignment | Microsoft SQL Server (T-SQL)
-- Open this file in SSMS and execute the entire script.
-- Source CSV rows are embedded as INSERT statements for a standalone submission.

IF DB_ID(N'joins') IS NULL
    CREATE DATABASE [joins];
GO
USE [joins];

CREATE TABLE dbo.movies (
    movie_id INT NOT NULL CONSTRAINT PK_movies PRIMARY KEY,
    title NVARCHAR(255) NOT NULL,
    budget BIGINT NOT NULL
);

CREATE TABLE dbo.credits (
    credit_id INT NOT NULL CONSTRAINT PK_credits PRIMARY KEY,
    movie_id INT NOT NULL CONSTRAINT FK_credits_movies REFERENCES dbo.movies (movie_id),
    person_name NVARCHAR(255) NOT NULL,
    role_type NVARCHAR(100) NOT NULL,
    character_name NVARCHAR(255) NULL,
    department NVARCHAR(100) NOT NULL,
    gender NVARCHAR(50) NOT NULL,
    nationality NVARCHAR(100) NOT NULL,
    salary BIGINT NOT NULL,
    credit_order INT NOT NULL
);

-- Users can rate multiple movies. The source contains unique user/movie pairs.
CREATE TABLE dbo.ratings (
    user_id INT NOT NULL,
    movie_id INT NOT NULL CONSTRAINT FK_ratings_movies REFERENCES dbo.movies (movie_id),
    rating DECIMAL(4, 2) NOT NULL,
    CONSTRAINT PK_ratings PRIMARY KEY (user_id, movie_id)
);

-- Data from movies.csv (100 rows).
INSERT INTO dbo.movies (movie_id, title, budget)
VALUES
    (1, N'the shawshank redemption', 25000000),
    (2, N'the godfather', 6000000),
    (3, N'the dark knight', 185000000),
    (4, N'pulp fiction', 8000000),
    (5, N'forrest gump', 55000000),
    (6, N'inception', 160000000),
    (7, N'fight club', 63000000),
    (8, N'the matrix', 63000000),
    (9, N'goodfellas', 25000000),
    (10, N'interstellar', 165000000),
    (11, N'gladiator', 103000000),
    (12, N'the lord of the rings: the fellowship of the ring', 93000000),
    (13, N'the lord of the rings: the two towers', 94000000),
    (14, N'the lord of the rings: the return of the king', 94000000),
    (15, N'star wars: a new hope', 11000000),
    (16, N'star wars: the empire strikes back', 18000000),
    (17, N'star wars: return of the jedi', 32500000),
    (18, N'the silence of the lambs', 19000000),
    (19, N'saving private ryan', 70000000),
    (20, N'jurassic park', 63000000),
    (21, N'titanic', 200000000),
    (22, N'avatar', 237000000),
    (23, N'avengers: endgame', 356000000),
    (24, N'avengers: infinity war', 325000000),
    (25, N'iron man', 140000000),
    (26, N'the avengers', 220000000),
    (27, N'black panther', 200000000),
    (28, N'joker', 55000000),
    (29, N'parasite', 11400000),
    (30, N'whiplash', 3300000),
    (31, N'the social network', 40000000),
    (32, N'dunkirk', 100000000),
    (33, N'mad max: fury road', 150000000),
    (34, N'braveheart', 72000000),
    (35, N'the green mile', 60000000),
    (36, N'se7en', 33000000),
    (37, N'the lion king', 45000000),
    (38, N'toy story', 30000000),
    (39, N'finding nemo', 94000000),
    (40, N'up', 175000000),
    (41, N'coco', 175000000),
    (42, N'inside out', 175000000),
    (43, N'shrek', 60000000),
    (44, N'the incredibles', 92000000),
    (45, N'ratatouille', 150000000),
    (46, N'the wolf of wall street', 100000000),
    (47, N'django unchained', 100000000),
    (48, N'the hateful eight', 44000000),
    (49, N'once upon a time in hollywood', 90000000),
    (50, N'casablanca', 870000),
    (51, N'citizen kane', 839000),
    (52, N'vertigo', 2470000),
    (53, N'psycho', 806000),
    (54, N'the shining', 19000000),
    (55, N'apocalypse now', 31500000),
    (56, N'alien', 11000000),
    (57, N'aliens', 18500000),
    (58, N'blade runner', 30000000),
    (59, N'terminator 2: judgment day', 102000000),
    (60, N'the terminator', 6400000),
    (61, N'die hard', 28000000),
    (62, N'leon: the professional', 16000000),
    (63, N'the prestige', 40000000),
    (64, N'memento', 9000000),
    (65, N'the departed', 90000000),
    (66, N'shutter island', 80000000),
    (67, N'american beauty', 15000000),
    (68, N'american psycho', 7000000),
    (69, N'no country for old men', 25000000),
    (70, N'there will be blood', 25000000),
    (71, N'the revenant', 135000000),
    (72, N'gravity', 100000000),
    (73, N'birdman', 18000000),
    (74, N'la la land', 30000000),
    (75, N'a beautiful mind', 60000000),
    (76, N'rocky', 1000000),
    (77, N'creed', 35000000),
    (78, N'the fighter', 25000000),
    (79, N'heat', 60000000),
    (80, N'scarface', 25000000),
    (81, N'et the extra terrestrial', 10500000),
    (82, N'back to the future', 19000000),
    (83, N'the breakfast club', 1000000),
    (84, N'ferris buellers day off', 6000000),
    (85, N'indiana jones and the raiders of the lost ark', 18000000),
    (86, N'the truman show', 60000000),
    (87, N'the big lebowski', 15000000),
    (88, N'no time to die', 250000000),
    (89, N'skyfall', 200000000),
    (90, N'casino royale', 150000000),
    (91, N'the dark knight rises', 250000000),
    (92, N'man of steel', 225000000),
    (93, N'batman begins', 150000000),
    (94, N'wonder woman', 149000000),
    (95, N'justice league', 300000000),
    (96, N'gladiator', 103000000),
    (97, N'logans run', 9000000),
    (98, N'heat (alternate listing)', 60000000),
    (99, N'dunkirk (alternate listing)', 100000000),
    (100, N'inception (alternate listing)', 160000000);

-- Data from movie_credits.csv (69 rows).
INSERT INTO dbo.credits (credit_id, movie_id, person_name, role_type, character_name, department, gender, nationality, salary, credit_order)
VALUES
    (1, 1, N'frank darabont', N'director', NULL, N'crew', N'male', N'usa', 5000000, 1),
    (2, 2, N'francis ford coppola', N'director', NULL, N'crew', N'male', N'usa', 6000000, 1),
    (3, 3, N'christopher nolan', N'director', NULL, N'crew', N'male', N'uk', 20000000, 1),
    (4, 3, N'christian bale', N'actor', N'batman', N'cast', N'male', N'uk', 15000000, 2),
    (5, 4, N'quentin tarantino', N'director', NULL, N'crew', N'male', N'usa', 8000000, 1),
    (6, 6, N'christopher nolan', N'director', NULL, N'crew', N'male', N'uk', 20000000, 1),
    (7, 6, N'leonardo dicaprio', N'actor', N'dom cobb', N'cast', N'male', N'usa', 20000000, 2),
    (8, 7, N'david fincher', N'director', NULL, N'crew', N'male', N'usa', 9000000, 1),
    (9, 7, N'brad pitt', N'actor', N'tyler durden', N'cast', N'male', N'usa', 12000000, 2),
    (10, 8, N'lana wachowski', N'director', NULL, N'crew', N'female', N'usa', 10000000, 1),
    (11, 8, N'keanu reeves', N'actor', N'neo', N'cast', N'male', N'canada', 10000000, 2),
    (12, 9, N'martin scorsese', N'director', NULL, N'crew', N'male', N'usa', 12000000, 1),
    (13, 10, N'christopher nolan', N'director', NULL, N'crew', N'male', N'uk', 20000000, 1),
    (14, 10, N'matthew mcconaughey', N'actor', N'cooper', N'cast', N'male', N'usa', 15000000, 2),
    (15, 12, N'peter jackson', N'director', NULL, N'crew', N'male', N'new zealand', 15000000, 1),
    (16, 12, N'elijah wood', N'actor', N'frodo', N'cast', N'male', N'usa', 5000000, 2),
    (17, 15, N'george lucas', N'director', NULL, N'crew', N'male', N'usa', 5000000, 1),
    (18, 15, N'harrison ford', N'actor', N'han solo', N'cast', N'male', N'usa', 10000000, 2),
    (19, 18, N'jonathan demme', N'director', NULL, N'crew', N'male', N'usa', 4000000, 1),
    (20, 19, N'steven spielberg', N'director', NULL, N'crew', N'male', N'usa', 20000000, 1),
    (21, 21, N'james cameron', N'director', NULL, N'crew', N'male', N'canada', 20000000, 1),
    (22, 21, N'kate winslet', N'actor', N'rose', N'cast', N'female', N'uk', 8000000, 2),
    (23, 22, N'james cameron', N'director', NULL, N'crew', N'male', N'canada', 25000000, 1),
    (24, 23, N'anthony russo', N'director', NULL, N'crew', N'male', N'usa', 10000000, 1),
    (25, 24, N'joe russo', N'director', NULL, N'crew', N'male', N'usa', 10000000, 1),
    (26, 25, N'jon favreau', N'director', NULL, N'crew', N'male', N'usa', 5000000, 1),
    (27, 28, N'todd phillips', N'director', NULL, N'crew', N'male', N'usa', 8000000, 1),
    (28, 28, N'joaquin phoenix', N'actor', N'arthur fleck', N'cast', N'male', N'usa', 10000000, 2),
    (29, 29, N'bong joon ho', N'director', NULL, N'crew', N'male', N'south korea', 5000000, 1),
    (30, 30, N'damien chazelle', N'director', NULL, N'crew', N'male', N'usa', 3000000, 1),
    (31, 30, N'j.k. simmons', N'actor', N'fletcher', N'cast', N'male', N'usa', 2000000, 2),
    (32, 31, N'david fincher', N'director', NULL, N'crew', N'male', N'usa', 8000000, 1),
    (33, 32, N'christopher nolan', N'director', NULL, N'crew', N'male', N'uk', 15000000, 1),
    (34, 33, N'george miller', N'director', NULL, N'crew', N'male', N'australia', 10000000, 1),
    (35, 34, N'mel gibson', N'director', NULL, N'crew', N'male', N'australia', 5000000, 1),
    (36, 35, N'frank darabont', N'director', NULL, N'crew', N'male', N'usa', 5000000, 1),
    (37, 36, N'david fincher', N'director', NULL, N'crew', N'male', N'usa', 7000000, 1),
    (38, 37, N'roger allers', N'director', NULL, N'crew', N'male', N'usa', 4000000, 1),
    (39, 38, N'john lasseter', N'director', NULL, N'crew', N'male', N'usa', 5000000, 1),
    (40, 39, N'andrew stanton', N'director', NULL, N'crew', N'male', N'usa', 5000000, 1),
    (41, 40, N'pete docter', N'director', NULL, N'crew', N'male', N'usa', 6000000, 1),
    (42, 41, N'lee unkrich', N'director', NULL, N'crew', N'male', N'usa', 6000000, 1),
    (43, 42, N'pete docter', N'director', NULL, N'crew', N'male', N'usa', 6000000, 1),
    (44, 43, N'andrew adamson', N'director', NULL, N'crew', N'male', N'canada', 3000000, 1),
    (45, 44, N'brad bird', N'director', NULL, N'crew', N'male', N'usa', 8000000, 1),
    (46, 45, N'brad bird', N'director', NULL, N'crew', N'male', N'usa', 8000000, 1),
    (47, 46, N'martin scorsese', N'director', NULL, N'crew', N'male', N'usa', 12000000, 1),
    (48, 47, N'quentin tarantino', N'director', NULL, N'crew', N'male', N'usa', 10000000, 1),
    (49, 50, N'michael curtiz', N'director', NULL, N'crew', N'male', N'usa', 1000000, 1),
    (50, 51, N'orson welles', N'director', NULL, N'crew', N'male', N'usa', 500000, 1),
    (51, 52, N'alfred hitchcock', N'director', NULL, N'crew', N'male', N'uk', 2000000, 1),
    (52, 53, N'alfred hitchcock', N'director', NULL, N'crew', N'male', N'uk', 2000000, 1),
    (53, 54, N'stanley kubrick', N'director', NULL, N'crew', N'male', N'uk', 5000000, 1),
    (54, 55, N'francis ford coppola', N'director', NULL, N'crew', N'male', N'usa', 8000000, 1),
    (55, 56, N'ridley scott', N'director', NULL, N'crew', N'male', N'uk', 5000000, 1),
    (56, 57, N'james cameron', N'director', NULL, N'crew', N'male', N'canada', 8000000, 1),
    (57, 58, N'ridley scott', N'director', NULL, N'crew', N'male', N'uk', 8000000, 1),
    (58, 59, N'james cameron', N'director', NULL, N'crew', N'male', N'canada', 15000000, 1),
    (59, 60, N'james cameron', N'director', NULL, N'crew', N'male', N'canada', 2000000, 1),
    (60, 61, N'john mctiernan', N'director', NULL, N'crew', N'male', N'usa', 5000000, 1),
    (61, 62, N'luc besson', N'director', NULL, N'crew', N'male', N'france', 3000000, 1),
    (62, 63, N'christopher nolan', N'director', NULL, N'crew', N'male', N'uk', 10000000, 1),
    (63, 64, N'christopher nolan', N'director', NULL, N'crew', N'male', N'uk', 3000000, 1),
    (64, 65, N'martin scorsese', N'director', NULL, N'crew', N'male', N'usa', 10000000, 1),
    (65, 66, N'martin scorsese', N'director', NULL, N'crew', N'male', N'usa', 10000000, 1),
    (66, 67, N'david fincher', N'director', NULL, N'crew', N'male', N'usa', 8000000, 1),
    (67, 68, N'sam mendes', N'director', NULL, N'crew', N'male', N'uk', 5000000, 1),
    (68, 69, N'mary harron', N'director', NULL, N'crew', N'female', N'canada', 3000000, 1),
    (69, 70, N'joel coen', N'director', NULL, N'crew', N'male', N'usa', 8000000, 1);

-- Data from movie_ratings.csv (301 rows).
INSERT INTO dbo.ratings (user_id, movie_id, rating)
VALUES
    (155, 1, 4.2),
    (201, 1, 3.8),
    (1001, 1, 4.6),
    (2001, 1, 4.1),
    (178, 2, 4.5),
    (1002, 2, 4.8),
    (2002, 2, 4.3),
    (199, 3, 2.9),
    (1003, 3, 4.7),
    (2003, 3, 4.5),
    (144, 4, 4.1),
    (1004, 4, 4.2),
    (2004, 4, 4.0),
    (167, 5, 3.6),
    (1005, 5, 4.5),
    (2005, 5, 4.1),
    (189, 6, 4.9),
    (1006, 6, 4.9),
    (2006, 6, 4.6),
    (120, 7, 3.3),
    (1007, 7, 4.4),
    (2007, 7, 4.2),
    (131, 8, 4.0),
    (1008, 8, 4.7),
    (2008, 8, 4.3),
    (145, 9, 4.7),
    (1009, 9, 4.6),
    (2009, 9, 4.4),
    (160, 10, 3.2),
    (1010, 10, 4.9),
    (2010, 10, 4.7),
    (170, 11, 4.8),
    (1011, 11, 4.8),
    (2011, 11, 4.5),
    (180, 12, 3.9),
    (1012, 12, 4.7),
    (2012, 12, 4.4),
    (190, 13, 4.4),
    (1013, 13, 4.6),
    (2013, 13, 4.3),
    (200, 14, 2.8),
    (1014, 14, 4.9),
    (2014, 14, 4.8),
    (210, 15, 3.7),
    (1015, 15, 4.5),
    (2015, 15, 4.2),
    (220, 16, 4.6),
    (1016, 16, 4.8),
    (2016, 16, 4.6),
    (230, 17, 3.5),
    (1017, 17, 4.4),
    (2017, 17, 4.1),
    (240, 18, 4.1),
    (1018, 18, 4.7),
    (2018, 18, 4.5),
    (250, 19, 4.3),
    (1019, 19, 4.6),
    (2019, 19, 4.3),
    (260, 20, 3.0),
    (1020, 20, 4.5),
    (2020, 20, 4.2),
    (270, 21, 4.2),
    (1021, 21, 4.8),
    (2021, 21, 4.6),
    (280, 22, 3.8),
    (1022, 22, 4.9),
    (2022, 22, 4.7),
    (290, 23, 4.7),
    (1023, 23, 4.9),
    (2023, 23, 4.8),
    (300, 24, 3.4),
    (1024, 24, 4.8),
    (2024, 24, 4.6),
    (155, 25, 4.0),
    (1025, 25, 4.6),
    (2025, 25, 4.3),
    (201, 26, 3.6),
    (1026, 26, 4.7),
    (2026, 26, 4.4),
    (178, 27, 4.5),
    (1027, 27, 4.8),
    (2027, 27, 4.6),
    (199, 28, 2.7),
    (1028, 28, 4.5),
    (2028, 28, 4.2),
    (144, 29, 4.1),
    (1029, 29, 4.9),
    (2029, 29, 4.8),
    (167, 30, 3.9),
    (1030, 30, 4.8),
    (2030, 30, 4.7),
    (189, 31, 4.8),
    (1031, 31, 4.7),
    (2031, 31, 4.5),
    (120, 32, 3.3),
    (1032, 32, 4.6),
    (2032, 32, 4.3),
    (131, 33, 4.0),
    (1033, 33, 4.8),
    (2033, 33, 4.6),
    (145, 34, 4.7),
    (1034, 34, 4.7),
    (2034, 34, 4.4),
    (160, 35, 3.2),
    (1035, 35, 4.8),
    (2035, 35, 4.6),
    (170, 36, 4.8),
    (1036, 36, 4.9),
    (2036, 36, 4.7),
    (180, 37, 3.9),
    (1037, 37, 4.6),
    (2037, 37, 4.3),
    (190, 38, 4.4),
    (1038, 38, 4.7),
    (2038, 38, 4.5),
    (200, 39, 2.8),
    (1039, 39, 4.8),
    (2039, 39, 4.6),
    (210, 40, 3.7),
    (1040, 40, 4.6),
    (2040, 40, 4.4),
    (220, 41, 4.6),
    (1041, 41, 4.7),
    (2041, 41, 4.5),
    (230, 42, 3.5),
    (1042, 42, 4.8),
    (2042, 42, 4.6),
    (240, 43, 4.1),
    (1043, 43, 4.5),
    (2043, 43, 4.3),
    (250, 44, 4.3),
    (1044, 44, 4.7),
    (2044, 44, 4.4),
    (260, 45, 3.0),
    (1045, 45, 4.8),
    (2045, 45, 4.6),
    (270, 46, 4.2),
    (1046, 46, 4.6),
    (2046, 46, 4.3),
    (280, 47, 3.8),
    (1047, 47, 4.8),
    (2047, 47, 4.6),
    (290, 48, 4.7),
    (1048, 48, 4.5),
    (2048, 48, 4.2),
    (300, 49, 3.4),
    (1049, 49, 4.7),
    (2049, 49, 4.5),
    (155, 50, 4.0),
    (1050, 50, 4.6),
    (2050, 50, 4.3),
    (201, 51, 3.6),
    (1051, 51, 4.7),
    (2051, 51, 4.4),
    (178, 52, 4.5),
    (1052, 52, 4.6),
    (2052, 52, 4.3),
    (199, 53, 2.9),
    (1053, 53, 4.8),
    (2053, 53, 4.6),
    (144, 54, 4.1),
    (1054, 54, 4.7),
    (2054, 54, 4.5),
    (167, 55, 3.6),
    (1055, 55, 4.6),
    (2055, 55, 4.3),
    (189, 56, 4.9),
    (1056, 56, 4.9),
    (2056, 56, 4.7),
    (120, 57, 3.3),
    (1057, 57, 4.8),
    (2057, 57, 4.6),
    (131, 58, 4.0),
    (1058, 58, 4.7),
    (2058, 58, 4.4),
    (145, 59, 4.7),
    (1059, 59, 4.9),
    (2059, 59, 4.8),
    (160, 60, 3.2),
    (1060, 60, 4.5),
    (2060, 60, 4.2),
    (170, 61, 4.8),
    (1061, 61, 4.7),
    (2061, 61, 4.5),
    (180, 62, 3.9),
    (1062, 62, 4.8),
    (2062, 62, 4.6),
    (190, 63, 4.4),
    (1063, 63, 4.9),
    (2063, 63, 4.7),
    (200, 64, 2.8),
    (1064, 64, 4.8),
    (2064, 64, 4.6),
    (210, 65, 3.7),
    (1065, 65, 4.7),
    (2065, 65, 4.4),
    (220, 66, 4.6),
    (1066, 66, 4.6),
    (2066, 66, 4.3),
    (230, 67, 3.5),
    (1067, 67, 4.7),
    (2067, 67, 4.5),
    (240, 68, 4.1),
    (1068, 68, 4.5),
    (2068, 68, 4.2),
    (250, 69, 4.3),
    (1069, 69, 4.6),
    (2069, 69, 4.3),
    (260, 70, 3.0),
    (1070, 70, 4.7),
    (2070, 70, 4.4),
    (270, 71, 4.2),
    (1071, 71, 4.8),
    (2071, 71, 4.6),
    (280, 72, 3.8),
    (1072, 72, 4.7),
    (2072, 72, 4.4),
    (290, 73, 4.7),
    (1073, 73, 4.6),
    (2073, 73, 4.3),
    (300, 74, 3.4),
    (1074, 74, 4.7),
    (2074, 74, 4.5),
    (155, 75, 4.0),
    (1075, 75, 4.8),
    (2075, 75, 4.6),
    (201, 76, 3.6),
    (1076, 76, 4.7),
    (2076, 76, 4.4),
    (178, 77, 4.5),
    (1077, 77, 4.8),
    (2077, 77, 4.6),
    (199, 78, 2.9),
    (1078, 78, 4.6),
    (2078, 78, 4.3),
    (144, 79, 4.1),
    (1079, 79, 4.7),
    (2079, 79, 4.5),
    (167, 80, 3.6),
    (1080, 80, 4.5),
    (2080, 80, 4.2),
    (189, 81, 4.9),
    (1081, 81, 4.8),
    (2081, 81, 4.6),
    (120, 82, 3.3),
    (1082, 82, 4.9),
    (2082, 82, 4.7),
    (131, 83, 4.0),
    (1083, 83, 4.7),
    (2083, 83, 4.4),
    (145, 84, 4.7),
    (1084, 84, 4.6),
    (2084, 84, 4.3),
    (160, 85, 3.2),
    (1085, 85, 4.8),
    (2085, 85, 4.6),
    (170, 86, 4.8),
    (1086, 86, 4.7),
    (2086, 86, 4.5),
    (180, 87, 3.9),
    (1087, 87, 4.6),
    (2087, 87, 4.3),
    (190, 88, 4.4),
    (1088, 88, 4.8),
    (2088, 88, 4.6),
    (200, 89, 2.8),
    (1089, 89, 4.7),
    (2089, 89, 4.5),
    (210, 90, 3.7),
    (1090, 90, 4.6),
    (2090, 90, 4.3),
    (220, 91, 4.6),
    (1091, 91, 4.8),
    (2091, 91, 4.6),
    (230, 92, 3.5),
    (1092, 92, 4.7),
    (2092, 92, 4.4),
    (240, 93, 4.1),
    (1093, 93, 4.6),
    (2093, 93, 4.3),
    (250, 94, 4.3),
    (1094, 94, 4.8),
    (2094, 94, 4.6),
    (260, 95, 3.0),
    (1095, 95, 4.7),
    (2095, 95, 4.4),
    (270, 96, 4.2),
    (1096, 96, 4.8),
    (2096, 96, 4.6),
    (280, 97, 3.8),
    (1097, 97, 4.6),
    (2097, 97, 4.3),
    (290, 98, 4.7),
    (1098, 98, 4.7),
    (2098, 98, 4.5),
    (300, 99, 3.4),
    (1099, 99, 4.6),
    (2099, 99, 4.3),
    (155, 100, 4.0),
    (1100, 100, 4.7),
    (2100, 100, 4.5);

-- 1. Movie IDs that appear in Ratings, once per movie.
SELECT DISTINCT movie_id
FROM dbo.ratings
ORDER BY movie_id;

-- 2. Movie titles with their individual ratings.
SELECT m.title, r.rating
FROM dbo.movies AS m
INNER JOIN dbo.ratings AS r ON r.movie_id = m.movie_id
ORDER BY m.movie_id, r.user_id;

-- 3. Titles and budgets of rated movies, once per movie.
SELECT m.title, m.budget
FROM dbo.movies AS m
WHERE EXISTS (
    SELECT 1 FROM dbo.ratings AS r WHERE r.movie_id = m.movie_id
)
ORDER BY m.movie_id;

-- 4. Movies that also appear in Credits.
SELECT m.movie_id, m.title, m.budget
FROM dbo.movies AS m
WHERE EXISTS (
    SELECT 1 FROM dbo.credits AS c WHERE c.movie_id = m.movie_id
)
ORDER BY m.movie_id;

-- 5. All movies and their ratings, including unrated movies.
SELECT m.movie_id, m.title, r.rating
FROM dbo.movies AS m
LEFT JOIN dbo.ratings AS r ON r.movie_id = m.movie_id
ORDER BY m.movie_id, r.user_id;

-- 6. Movies with no ratings.
SELECT m.movie_id, m.title, m.budget
FROM dbo.movies AS m
LEFT JOIN dbo.ratings AS r ON r.movie_id = m.movie_id
WHERE r.movie_id IS NULL
ORDER BY m.movie_id;

-- 7. Average rating for each movie. Unrated movies have a NULL average.
SELECT m.title, AVG(r.rating) AS average_rating
FROM dbo.movies AS m
LEFT JOIN dbo.ratings AS r ON r.movie_id = m.movie_id
GROUP BY m.movie_id, m.title
ORDER BY m.movie_id;

-- 8. All movie IDs from both tables, matched where possible.
SELECT m.movie_id AS movies_movie_id, r.movie_id AS ratings_movie_id
FROM dbo.movies AS m
FULL OUTER JOIN (SELECT DISTINCT movie_id FROM dbo.ratings) AS r
    ON r.movie_id = m.movie_id
ORDER BY COALESCE(m.movie_id, r.movie_id);

-- 9. Movie IDs found in exactly one table.
-- The Ratings foreign key prevents orphan IDs in the imported data.
SELECT COALESCE(m.movie_id, r.movie_id) AS movie_id,
       CASE WHEN r.movie_id IS NULL THEN 'Movies only' ELSE 'Ratings only' END AS found_in
FROM dbo.movies AS m
FULL OUTER JOIN (SELECT DISTINCT movie_id FROM dbo.ratings) AS r
    ON r.movie_id = m.movie_id
WHERE m.movie_id IS NULL OR r.movie_id IS NULL
ORDER BY movie_id;

-- 10. IDs from both tables without duplicates.
SELECT movie_id FROM dbo.movies
UNION
SELECT movie_id FROM dbo.ratings
ORDER BY movie_id;

-- 11. IDs from both tables, keeping every occurrence.
SELECT movie_id FROM dbo.movies
UNION ALL
SELECT movie_id FROM dbo.ratings
ORDER BY movie_id;

-- 12. All movie titles and rating user IDs in one text column.
SELECT title AS title_or_user_id FROM dbo.movies
UNION ALL
SELECT CAST(user_id AS NVARCHAR(255)) FROM dbo.ratings;

-- 13. Movies rated by more than 10 distinct users.
SELECT m.movie_id, m.title, COUNT(DISTINCT r.user_id) AS user_count
FROM dbo.movies AS m
INNER JOIN dbo.ratings AS r ON r.movie_id = m.movie_id
GROUP BY m.movie_id, m.title
HAVING COUNT(DISTINCT r.user_id) > 10
ORDER BY user_count DESC, m.movie_id;

-- 14. Movies with an average above the average of all individual ratings.
SELECT m.movie_id, m.title, AVG(r.rating) AS average_rating
FROM dbo.movies AS m
INNER JOIN dbo.ratings AS r ON r.movie_id = m.movie_id
GROUP BY m.movie_id, m.title
HAVING AVG(r.rating) > (SELECT AVG(rating) FROM dbo.ratings)
ORDER BY average_rating DESC, m.movie_id;

-- 15. Movies listed in Credits with no ratings.
SELECT m.movie_id, m.title
FROM dbo.movies AS m
WHERE EXISTS (
    SELECT 1 FROM dbo.credits AS c WHERE c.movie_id = m.movie_id
)
AND NOT EXISTS (
    SELECT 1 FROM dbo.ratings AS r WHERE r.movie_id = m.movie_id
)
ORDER BY m.movie_id;
