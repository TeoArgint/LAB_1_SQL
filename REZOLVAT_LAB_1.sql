CREATE DATABASE Company;
USE Company;

CREATE TABLE Firm (
    id_firm INT PRIMARY KEY,
    name_firm VARCHAR(100),
    branch VARCHAR(50),
    revenue DECIMAL(12,2)
);

INSERT INTO Firm (id_firm, name_firm, branch, revenue)
VALUES
(1, 'TechVision', 'Cluj', 2500000.00),
(2, 'NextPlay Studios', 'Bucuresti', 480000.00),
(3, 'GameCore', 'Iasi', 150000.75);

CREATE TABLE Department (
    id_dep INT PRIMARY KEY,
    name_dep VARCHAR(100),
    location_dep VARCHAR(100),
);

INSERT INTO Department (id_dep, name_dep, location_dep)
VALUES
(11, 'Backend', 'Cluj'),
(241, 'Frontend', 'Bucuresti');

CREATE TABLE Dep_Firm (
    id_dep INT,
    id_firm INT,
    PRIMARY KEY (id_dep, id_firm),
    FOREIGN KEY (id_dep) REFERENCES Department(id_dep)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (id_firm) REFERENCES Firm(id_firm)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

INSERT INTO Dep_Firm (id_dep, id_firm)
VALUES
(11,1),
(11,2),
(241,2);

CREATE TABLE Developper (
    id_dev INT PRIMARY KEY,
    name_dev VARCHAR(50),
    role_dev VARCHAR(50),
    salary DECIMAL(10,2),
    id_dep INT,
    FOREIGN KEY (id_dep) REFERENCES Department(id_dep)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
);

INSERT INTO Developper(id_dev, name_dev, role_dev, salary, id_dep)
VALUES
(1, 'Alice','FrontEnd', 2500, 241),
(2, 'Bob','FrontEnd', 3000, 241),
(3, 'Charlie','BackEnd', 4000, 11);

CREATE TABLE Mechanics (
    id_mec int PRIMARY KEY,
    name_mec VARCHAR(100),
    description_mec VARCHAR(200),
);

INSERT INTO Mechanics (id_mec, name_mec, description_mec)
VALUES
(1, 'Sanity System', 'În jocurile horror, jucătorul își pierde treptat sănătatea mentală pe măsură ce este expus la evenimente terifiante. Pe măsură ce scade, apar halucinații și distorsiuni vizuale.'),
(2, 'Bullet Time', 'În jocurile FPS, jucătorul poate încetini timpul pentru câteva secunde, obținând precizie crescută în luptă și posibilitatea de a evita gloanțele.'),
(3, 'Dynamic Cover System', 'Un sistem tactic de acoperire ce permite jucătorului să se ascundă, să tragă de după obstacole și să se miște fluid între zone de protecție.');

CREATE TABLE Dev_Mec (
    id_dev INT,
    id_mec INT,
    PRIMARY KEY(id_dev, id_mec),
    FOREIGN KEY (id_dev) REFERENCES Developper(id_dev)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (id_mec) REFERENCES Mechanics(id_mec)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

INSERT INTO Dev_Mec(id_dev, id_mec)
VALUES
(1, 2),
(2,3);

CREATE TABLE Game_Title (
    id_game INT PRIMARY KEY,
    title_game VARCHAR(100),
    release_date DATE,
    price DECIMAL(10,2),
);

INSERT INTO Game_Title (id_game, title_game, release_date, price)
VALUES
(1, 'Haunted Mansion', '2025-10-31', 59.99),
(2, 'Bullet Storm', '2025-09-15', 49.99);

CREATE TABLE Dev_Game_Title (
    id_dev INT,
    id_game INT,
    PRIMARY KEY (id_dev, id_game),
    FOREIGN KEY (id_dev) REFERENCES Developper(id_dev)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (id_game) REFERENCES Game_Title(id_game)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

INSERT INTO Dev_Game_Title (id_dev, id_game)
VALUES
(1,2),
(2,2),
(2,1);

CREATE TABLE Genre (
    id_gen INT PRIMARY KEY,
    name_gen VARCHAR(100),
    game_type VARCHAR(20),
);

INSERT INTO Genre (id_gen, name_gen, game_type)
VALUES
(144, 'Haunted Horror', 'Horror'),
(256, 'Action Shooter', 'FPS'),
(391, 'Mystery Adventure', 'Adventure');

CREATE TABLE Mec_Genre (
    id_mec INT,
    id_gen INT,
    PRIMARY KEY (id_mec, id_gen),
    FOREIGN KEY (id_mec) REFERENCES Mechanics(id_mec)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (id_gen) REFERENCES Genre(id_gen)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

INSERT INTO Mec_Genre (id_gen, id_mec)
VALUES
(144, 1),
(256, 2);

SELECT 'Firm' AS TableName;
SELECT * FROM Firm;
SELECT 'Department' AS TableName;
SELECT * FROM Department;
SELECT 'Dep_Firm' AS TableName;
SELECT * FROM Dep_Firm;
SELECT 'Developper' AS TableName;
SELECT * FROM Developper;
SELECT 'Mechanics' AS TableName;
SELECT * FROM Mechanics;
SELECT 'Game_Title' AS TableName;
SELECT * FROM Game_Title;
SELECT 'Dev_Game_Title' AS TableName;
SELECT * FROM Dev_Game_Title;
SELECT 'Genre' AS TableName;
SELECT * FROM Genre;
SELECT 'Mec_Genre' AS TableName;
SELECT * FROM Mec_Genre;