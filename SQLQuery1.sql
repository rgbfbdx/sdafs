CREATE OR REPLACE VIEW users_with_movies AS
SELECT 
    u.id AS user_id,
    u.username,
    u.email,
    m.id AS movie_id,
    m.title,
    m.release_year,
    m.created_at
FROM users u
LEFT JOIN movies m ON u.id = m.user_id
ORDER BY u.id, m.created_at;

SELECT * FROM users_with_movies;

CREATE OR REPLACE PROCEDURE add_user(
    p_username VARCHAR,
    p_email VARCHAR,
    p_password VARCHAR
)
LANGUAGE plpgsql
AS $$
BEGIN

    IF p_username IS NULL OR p_username = '' THEN
        RAISE EXCEPTION 'Username cannot be empty';
    END IF;

 
    IF p_email IS NULL OR p_email = '' THEN
        RAISE EXCEPTION 'Email cannot be empty';
    END IF;

    INSERT INTO users(username, email, password)
    VALUES (p_username, p_email, p_password);
END;
$$;

CALL add_user('john_doe', 'john@example.com', 'hashed_password');

INSERT INTO users(username, email, password)
VALUES ('test_user', 'test@mail.com', '12345');

INSERT INTO movies(title, release_year, user_id)
VALUES ('Matrix', 1999, 1);

SELECT * FROM users;
SELECT * FROM movies;

UPDATE users
SET username = 'updated_user'
WHERE id = 1;

UPDATE movies
SET title = 'Matrix Reloaded'
WHERE id = 1;

DELETE FROM movies WHERE id = 1;
DELETE FROM users WHERE id = 1;