CREATE DATABASE IF NOT EXISTS employee;
USE employee;

DROP TABLE IF EXISTS employeedetails;
DROP TABLE IF EXISTS postdetails;
DROP FUNCTION IF EXISTS emid;

CREATE TABLE postdetails(
    id INT NOT NULL PRIMARY KEY,
    postname VARCHAR(30),
    postingaddress VARCHAR(30)
);

CREATE TABLE employeedetails(
    fname VARCHAR(10) NOT NULL,
    mname VARCHAR(10) NOT NULL,
    lname VARCHAR(10) NOT NULL,
    age INT NOT NULL,
    salary INT NOT NULL,
    address VARCHAR(30) NOT NULL,
    postid INT NOT NULL,
    id VARCHAR(10) NOT NULL PRIMARY KEY,
    FOREIGN KEY(postid) REFERENCES postdetails(id)
);

DELIMITER $$
CREATE FUNCTION emid()
RETURNS VARCHAR(30)
DETERMINISTIC
BEGIN
    DECLARE totalrows VARCHAR(10);
    SELECT MAX(id) INTO totalrows FROM employeedetails;
    IF totalrows IS NULL THEN
        SET totalrows = 'EM100';
    ELSE
        SET totalrows = CONCAT(SUBSTR(totalrows,1,2), CAST(SUBSTR(totalrows,3) AS UNSIGNED)+1);
    END IF;
    RETURN totalrows;
END $$
DELIMITER ;

INSERT INTO postdetails VALUES
(202,'Software Developer','Delhi'),
(203,'Analyst','Mumbai'),
(204,'Devops Engineer','Ahemdabad'),
(205,'Computer Mechanics','Howrah'),
(206,'Web Developer','Surat');
