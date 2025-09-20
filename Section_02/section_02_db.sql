create database SportsclubDB;
GO

USE SportsclubDB;
GO

create table runner (
	id int identity(1,1) primary key,
	name VARCHAR(50) not null,
	main_distance int,
	age int,
	is_female bit
);

create table event (
	id INT IDENTITY(1,1) PRIMARY KEY,
	name VARCHAR(50),
	start_date DATE,
	city VARCHAR(50)
);

CREATE TABLE runner_event (
	runner_id INT,
	event_id INT,
	PRIMARY KEY(runner_id, event_id),
	FOREIGN KEY (runner_id) REFERENCES runner(id),
	FOREIGN KEY (event_id) REFERENCES event(id)
);






INSERT INTO runner (name, main_distance, age, is_female)
VALUES
('Alice Johnson', 5000, 25, 1),
('Bob Smith', 10000, 30, 0),
('Clara Davis', 1500, 22, 1),
('David Lee', 42195, 35, 0),
('Ella Brown', 10000, 28, 1),
('Frank White', 800, 20, 0),
('Grace Hall', 5000, 27, 1),
('Henry Adams', 21000, 33, 0),
('Ivy Carter', 1500, 19, 1),
('Jack Wilson', 10000, 29, 0);

INSERT INTO event (name, start_date, city)
VALUES
('London Marathon', '2025-04-20', 'London'),
('Warsaw Runs', '2025-05-15', 'Warsaw'),
('New Year Run', '2025-01-01', 'New York'),
('Berlin Sprint', '2025-06-10', 'Berlin'),
('Paris Half Marathon', '2025-07-05', 'Paris');


INSERT INTO runner_event (runner_id, event_id)
VALUES
(1, 1),  
(2, 1),  
(3, 4),  
(4, 1),  
(5, 2),  
(6, 4),  
(7, 5),  
(8, 1),  
(9, 3),  
(10, 2); 

DELETE FROM runner_event
WHERE event_id IN (2, 5);