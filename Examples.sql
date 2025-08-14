CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50),
    email VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users2 (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50),
    email VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO users(username,email) VALUES
("MosaMoganedi","mosa@gmail.com"),
("BradMoganedi","brad@gmail.com");

INSERT INTO users2(username,email,Fname) VALUES
("johnpaul","paul@gmail.com","John"),
("marklewis","lewis@gmail.com","Mark");

SELECT * FROM users WHERE email LIKE '%@gmail.com' ORDER BY id DESC;

/*Updating data*/
UPDATE users SET email = 'brandon@gmail.com' WHERE username = 'MosaMoganedi';

/*Adding colum*/
ALTER TABLE users ADD Fname VARCHAR(50);
ALTER TABLE users2 ADD Fname VARCHAR(50);

/*modify data*/
ALTER TABLE users MODIFY Fname VARCHAR(40) NOT NULL;
ALTER TABLE users2 MODIFY Fname VARCHAR(40) NOT NULL;

/*joining tables*/
SELECT 
    users.Fname, 
    users2.email
FROM 
    users
INNER JOIN 
    users2 ON users.id = users2.id;


UPDATE users SET Fname='Mosa' WHERE id = 1;
UPDATE users SET Fname='Brad' WHERE id = 2;

