CREATE TABLE salesman(
Salesman_ID INTEGER PRIMARY KEY,
Name TEXT,
City TEXT,
Comission INTEGER
);
 
CREATE TABLE Custmer(
Custmer_ID INTEGER,
Custmer_Name TEXT PRIMARY KEY,
City TEXT,
Salesman_ID INT
);

CREATE TABLE Orders(
Order_ID INT PRIMARY KEY,
Amount REAL, 
Custmer_ID INT,
Salesman_ID INT
);

INSERT INTO salesman VALUES
(101, 'Aditya', 'Mumbai', 25),
(202, 'Shambhavi', 'Lucknow',10),
(303, 'Kirti', 'Kochi', 20);

INSERT INTO Custmer VALUES
(111, 'Aryan', 'Kochi', 303),
(222, 'Deepanshu', 'Lucknow', 202),
(333, 'Lucky', 'Mumbai', 101),
(444, 'Preet', 'Mumbai', 101);

INSERT INTO Orders VALUES
(121, 57, 111,303),
(131, 345, 333, 101),
(141, 515, 222, 202),
(151, 514,444, 101);

SELECT Custmer.Custmer_Name,salesman.Name,salesman.City
FROM Custmer
JOIN salesman ON Custmer.City=salesman.City;

SELECT Custmer.Custmer_Name, salesman.Name
FROM Custmer
JOIN salesman ON Custmer.Salesman_ID=salesman.Salesman_ID;
