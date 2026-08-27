CREATE DATABASE Academy
GO

USE Academy
GO

CREATE TABLE Groups
(
	Id INT IDENTITY NOT NULL PRIMARY KEY,
	[Name] NVARCHAR(10) NOT NULL CHECK([Name] != '') UNIQUE,
	Rating TINYINT NOT NULL CHECK(Rating BETWEEN 0 AND 5),
	[Year] TINYINT NOT NULL CHECK([Year] BETWEEN 1 AND 5)
)

CREATE TABLE Departments
(
	Id INT IDENTITY NOT NULL PRIMARY KEY,
	Financing MONEY NOT NULL CHECK(Financing >= 0) DEFAULT 0,
	[Name] NVARCHAR(100) NOT NULL CHECK([Name] != '') UNIQUE
)

CREATE TABLE Faculties
(
	Id INT IDENTITY NOT NULL PRIMARY KEY,
	Dean NVARCHAR(MAX) NOT NULL CHECK(Dean != ''),
	[Name] NVARCHAR(100) NOT NULL CHECK([Name] != '') UNIQUE
)

CREATE TABLE Teachers
(
	Id INT IDENTITY NOT NULL PRIMARY KEY,
	EmploymentDate DATE NOT NULL CHECK(EmploymentDate >= '01.01.1990'),
	IsAssistant BIT NOT NULL DEFAULT 0,
	IsProfessor BIT NOT NULL DEFAULT 0,
	[Name] NVARCHAR(MAX) NOT NULL CHECK([Name] != ''),
	Position NVARCHAR(MAX) NOT NULL CHECK(Position != ''),
	Premium MONEY NOT NULL CHECK(Premium >= 0) DEFAULT 0,
	Salary MONEY NOT NULL CHECK(Salary >= 0),
	Surname NVARCHAR(MAX) NOT NULL CHECK(Surname != '')
)


INSERT INTO Faculties (Dean, [Name])
VALUES 
('Іван Коваленко', 'Computer Science'),
('Петро Бондар', 'Кібербезпека'),
('Олена Василенко', 'Прикладна математика'),
('Марія Ткаченко', 'Електроніка'),
('Андрій Шевченко', 'Автоматизація');

INSERT INTO Departments (Financing, [Name])
VALUES 
(10500.00, 'Artificial Intelligence'),
(26000.00, 'Computer Science'),
(15000.00, 'Software Development'),
(12000.00, 'Data Science'),
(9500.00,  'Networks');

INSERT INTO Groups ([Name], Rating, [Year])
VALUES 
('КН-51', 4, 5),
('КН-52', 1, 5),
('ПІ-51', 3, 5),
('ПМ-31', 5, 3),
('КБ-41', 2, 4);

INSERT INTO Teachers (EmploymentDate, IsAssistant, IsProfessor, [Name], Position, Premium, Salary, Surname)
VALUES 
('1995-05-12', 0, 1, 'Микола', 'Професор', 400.00, 1200.00, 'Олейник'),
('2005-09-01', 0, 1, 'Віталій', 'Професор', 500.00, 1100.00, 'Кравчук'),
('1998-03-15', 0, 0, 'Дмитро', 'Доцент', 300.00, 950.00, 'Козак'),
('2018-10-10', 1, 0, 'Анна', 'Асистент', 250.00, 500.00, 'Левченко'),
('2022-02-01', 1, 0, 'Олександр', 'Асистент', 180.00, 600.00, 'Павленко');


--TRUNCATE TABLE Faculties
--TRUNCATE TABLE Departments
--TRUNCATE TABLE Groups
--TRUNCATE TABLE Teachers

-- ЗАПИТИ

SELECT [Name], Financing, Id
FROM Departments


SELECT [Name] AS 'Group Name', Rating AS 'Group Rating'
FROM Groups


SELECT Surname, 
	   (Salary / Premium * 100) AS 'Salary / Premium',
	   (Salary / (Salary + Premium) * 100) AS 'Salary / (Salary + Premium)'
FROM Teachers


SELECT 'The dean of faculty ' + [Name] + ' is ' + Dean + '.'
FROM Faculties


SELECT Surname FROM Teachers
WHERE IsProfessor = 1 AND Salary > 1050


SELECT [Name] FROM Departments
WHERE Financing NOT BETWEEN 11000 AND 25000


SELECT [Name] FROM Departments
WHERE [Name] != 'Computer Science'


SELECT Surname, Position FROM Teachers
WHERE IsProfessor = 0


SELECT Surname, Position, Salary, Premium
FROM Teachers
WHERE IsAssistant = 1 AND Premium BETWEEN 160 AND 550


SELECT Surname, Salary
FROM Teachers
WHERE IsAssistant = 1


SELECT Surname, Position FROM Teachers
WHERE EmploymentDate <= '2000-01-01'


SELECT [Name] AS 'Name of Department'
FROM Departments
ORDER BY [NAME] ASC


SELECT Surname FROM Teachers
WHERE IsAssistant = 1 AND (Salary + Premium) <= 1200


SELECT [Name] FROM Groups
WHERE [Year] = 5 AND Rating BETWEEN 2 AND 4


SELECT Surname FROM Teachers
WHERE IsAssistant = 1 AND (Salary < 550 OR Premium < 200)




--SELECT * FROM Faculties
--SELECT * FROM Departments
--SELECT * FROM Groups
--SELECT * FROM Teachers