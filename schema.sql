-- Delete old database (prevents duplicate errors)
DROP DATABASE IF EXISTS onlineExam1;

-- Create database
CREATE DATABASE onlineExam1;
USE onlineExam1;

-----------------------------------------------------
-- USERS TABLE
-----------------------------------------------------

CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    role ENUM('student','admin') DEFAULT 'student',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-----------------------------------------------------
-- QUESTIONS TABLE
-----------------------------------------------------

CREATE TABLE questions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    question_text TEXT NOT NULL,
    option_a VARCHAR(255) NOT NULL,
    option_b VARCHAR(255) NOT NULL,
    option_c VARCHAR(255) NOT NULL,
    option_d VARCHAR(255) NOT NULL,
    correct_option CHAR(1) NOT NULL,
    subject VARCHAR(100)
);

-----------------------------------------------------
-- RESULTS TABLE
-----------------------------------------------------

CREATE TABLE results (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    score INT NOT NULL,
    total_questions INT NOT NULL,
    percentage DECIMAL(5,2),
    exam_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-----------------------------------------------------
-- SETTINGS TABLE
-----------------------------------------------------

CREATE TABLE settings (
    setting_key VARCHAR(50) PRIMARY KEY,
    setting_value VARCHAR(255) NOT NULL
);

-----------------------------------------------------
-- DEFAULT USERS
-----------------------------------------------------

INSERT INTO users (username,password,role) VALUES
('admin','admin123','admin'),
('user','user123','student');

-----------------------------------------------------
-- EXAM SETTINGS
-----------------------------------------------------

INSERT INTO settings (setting_key,setting_value)
VALUES ('exam_duration','10');

-----------------------------------------------------
-- WEB TECH QUESTIONS (15)
-----------------------------------------------------

INSERT INTO questions 
(question_text,option_a,option_b,option_c,option_d,correct_option,subject) VALUES
('Which HTML tag creates hyperlinks?','link tag','anchor tag','href tag','url tag','B','Web Tech'),
('Which CSS property controls text size?','font-style','text-size','font-size','font-weight','C','Web Tech'),
('Which HTML tag inserts an image?','img tag','image tag','src tag','picture tag','A','Web Tech'),
('Which attribute specifies image source?','href','src','link','url','B','Web Tech'),
('Which HTML element defines paragraph?','p tag','para tag','text tag','pg tag','A','Web Tech'),
('Which language runs in browser?','Java','Python','JavaScript','C++','C','Web Tech'),
('Which HTML element creates table?','table tag','tab tag','tr tag','td tag','A','Web Tech'),
('Which CSS property changes background color?','color','background-color','bgcolor','style','B','Web Tech'),
('Which HTML tag creates line break?','break tag','br tag','lb tag','newline tag','B','Web Tech'),
('Which HTML element creates unordered list?','ol tag','ul tag','li tag','list tag','B','Web Tech'),
('Which CSS property controls outer spacing?','margin','padding','gap','spacing','A','Web Tech'),
('Which HTML tag defines input field?','textfield tag','input tag','type tag','form tag','B','Web Tech'),
('Which tag includes JavaScript?','javascript tag','js tag','script tag','code tag','C','Web Tech'),
('Which CSS property changes text color?','font-color','text-color','color','style','C','Web Tech'),
('Which HTML tag defines page title?','head tag','title tag','meta tag','header tag','B','Web Tech');

-----------------------------------------------------
-- DATABASE QUESTIONS (15)
-----------------------------------------------------

INSERT INTO questions 
(question_text,option_a,option_b,option_c,option_d,correct_option,subject) VALUES
('Which SQL command retrieves data?','GET','SELECT','FETCH','OPEN','B','Database'),
('Which clause filters rows?','FILTER','WHERE','HAVING','CHECK','B','Database'),
('Which SQL command deletes table?','DELETE','DROP','REMOVE','CLEAR','B','Database'),
('Which SQL command updates records?','CHANGE','UPDATE','ALTER','MODIFY','B','Database'),
('Which clause sorts results?','SORT','ORDER BY','GROUP BY','ARRANGE','B','Database'),
('Which command inserts new record?','ADD','INSERT','PUT','CREATE','B','Database'),
('Which constraint ensures unique value?','PRIMARY KEY','UNIQUE','NOT NULL','DEFAULT','B','Database'),
('Which SQL function counts rows?','SUM()','TOTAL()','COUNT()','ADD()','C','Database'),
('Which keyword removes duplicate results?','DISTINCT','UNIQUE','FILTER','REMOVE','A','Database'),
('Which SQL command creates table?','CREATE TABLE','NEW TABLE','MAKE TABLE','ADD TABLE','A','Database'),
('Which clause groups records?','ORDER BY','GROUP BY','CLUSTER','COLLECT','B','Database'),
('Which SQL command deletes records?','DELETE','REMOVE','CLEAR','TRUNCATE','A','Database'),
('Which constraint prevents NULL values?','NOT NULL','PRIMARY KEY','UNIQUE','DEFAULT','A','Database'),
('Which keyword joins tables?','JOIN','CONNECT','MERGE','LINK','A','Database'),
('Which SQL command modifies table structure?','ALTER','CHANGE','UPDATE','MODIFY','A','Database');