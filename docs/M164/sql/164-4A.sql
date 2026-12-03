DROP DATABASE if EXISTS game_reviews;

CREATE DATABASE if NOT EXISTS game_reviews;

USE game_reviews;

DROP TABLE IF EXISTS reviews;

DROP TABLE IF EXISTS users;

DROP TABLE IF EXISTS games;

CREATE TABLE users (
    user_id INT auto_increment PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(100),
    created_at DATETIME default current_timestamp
);

CREATE TABLE games (
    game_id INT auto_increment PRIMARY KEY,
    spielname VARCHAR(100) NOT NULL,
    release_date date
);

CREATE TABLE reviews (
    review_id INT auto_increment PRIMARY KEY,
    user_id INT NOT NULL,
    game_id INT NOT NULL,
    bewertung INT NOT NULL CHECK (bewertung BETWEEN 1 AND 5),
    titel VARCHAR(255) NOT NULL,
    kommentar TEXT,
    review_date DATETIME default current_timestamp,
    CONSTRAINT fk_user FOREIGN KEY (user_id) REFERENCES users (user_id) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_game FOREIGN KEY (game_id) REFERENCES games (game_id) ON DELETE CASCADE ON UPDATE CASCADE
);

INSERT INTO
    users (username, email)
VALUES
    ('alice', 'alice@example.com'),
    ('bob', 'bob@example.com'),
    ('charlie', 'charlie@example.com');

INSERT INTO
    games (spielname, release_date)
VALUES
    ('spiel a', '2025-01-10'),
    ('spiel b', '2024-05-20'),
    ('spiel c', '2023-11-15');

INSERT INTO
    reviews (user_id, game_id, bewertung, titel, kommentar)
VALUES
    (1, 1, 5, 'tolles spiel', 'hat mir sehr gefallen'),
    (
        2,
        2,
        4,
        'gutes spiel',
        'spassig, aber kleine bugs'
    ),
    (
        3,
        3,
        3,
        'ok',
        'nicht schlecht, aber auch nicht super'
    );

INSERT INTO
    users (username, email)
VALUES
    (NULL, 'no_name@example.com');

INSERT INTO
    games (spielname, release_date)
VALUES
    (NULL, '2025-12-01');

INSERT INTO
    reviews (user_id, game_id, bewertung, titel, kommentar)
VALUES
    (
        1,
        1,
        6,
        'ungueltige bewertung',
        'bewertung ausserhalb skalierung'
    );

INSERT INTO
    reviews (user_id, game_id, bewertung, titel, kommentar)
VALUES
    (1, 1, 4, NULL, 'kein titel');
