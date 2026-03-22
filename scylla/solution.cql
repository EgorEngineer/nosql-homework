CREATE KEYSPACE homework
WITH replication = {'class': 'SimpleStrategy', 'replication_factor': 1};

USE homework;

CREATE TABLE posts_of_person
(
    user_id INT,
    username TEXT,
    post_id INT,
    content TEXT,
    created_at TIMESTAMP,
    PRIMARY KEY (user_id, created_at, post_id)
) WITH clustering order by (created_at desc);

CREATE TABLE posts_by_topic_and_day
(
    user_id INT,
    username TEXT,
    post_id INT,
    content TEXT,
    created_at TIMESTAMP,
    created_date DATE,
    topic_id INT,
    PRIMARY KEY ((topic_id,created_date), created_at, post_id)
) WITH clustering order by (created_at desc);


INSERT INTO posts_of_person (user_id, username, post_id, content, created_at)
VALUES (1, 'person1', 1, 'person1 first post', '2026-03-15 10:00:00');

INSERT INTO posts_of_person (user_id, username, post_id, content, created_at)
VALUES (1, 'person1', 2, 'person1 second post', '2026-03-16 12:30:00');

INSERT INTO posts_of_person (user_id, username, post_id, content, created_at)
VALUES (2, 'person2', 3, 'person2 latest post', '2026-03-16 18:45:00');

INSERT INTO posts_of_person (user_id, username, post_id, content, created_at)
VALUES (3, 'person3', 4, 'person3 post', '2026-03-17 08:20:00');

INSERT INTO posts_of_person (user_id, username, post_id, content, created_at)
VALUES (4, 'person4', 5, 'person4 post', '2026-03-15 13:30:00');


INSERT INTO posts_by_topic_and_day (user_id, username, post_id, content, created_at, created_date, topic_id)
VALUES (1, 'person1', 1, 'person1 first post', '2026-03-15 10:00:00', '2026-03-15', 1);

INSERT INTO posts_by_topic_and_day (user_id, username, post_id, content, created_at, created_date, topic_id)
VALUES (1, 'person1', 6, 'person1 first post clone', '2026-03-15 10:00:00', '2026-03-15', 1);

INSERT INTO posts_by_topic_and_day (user_id, username, post_id, content, created_at, created_date, topic_id)
VALUES (1, 'person1', 2, 'person1 second post', '2026-03-16 12:30:00', '2026-03-16', 1);

INSERT INTO posts_by_topic_and_day (user_id, username, post_id, content, created_at, created_date, topic_id)
VALUES (2, 'person2', 3, 'person2 latest post', '2026-03-16 18:45:00', '2026-03-16', 1);

INSERT INTO posts_by_topic_and_day (user_id, username, post_id, content, created_at, created_date, topic_id)
VALUES (3, 'person3', 4, 'person3 post', '2026-03-17 08:20:00', '2026-03-17', 2);

INSERT INTO posts_by_topic_and_day (user_id, username, post_id, content, created_at, created_date, topic_id)
VALUES (4, 'person4', 5, 'person4 post', '2026-03-15 13:30:00', '2026-03-15', 1);


--Задание 1: посты заданного пользователя, упорядоченные по времени создания поста
SELECT post_id, content, created_at
FROM posts_of_person
WHERE user_id = 1;

--Задание 2: последний пост заданного пользователя
SELECT post_id,content, created_at, username
FROM posts_of_person
WHERE user_id = 1
LIMIT 1;

--Задание 3: посты заданного пользователя после заданной даты
SELECT post_id, content, created_at
FROM posts_of_person
WHERE user_id = 2 AND created_at >= '2026-03-16';

--Задание 4: пользователи, сделавшие пост в заданный день по заданной теме, упорядоченные по времени
SELECT user_id, username, post_id, created_at
FROM posts_by_topic_and_day
WHERE created_date = '2026-03-15' AND topic_id = 1;