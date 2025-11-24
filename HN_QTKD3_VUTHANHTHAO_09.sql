CREATE DATABASE FootballManagement;
USE FootballManagement;

create table Players(
PlayerId VARCHAR(10) PRIMARY KEY,
FullName VARCHAR(100) NOT NULL,
DOB DATE,
Position ENUM('ThuMon', 'HauVe', 'TienVe', 'TienDao'),
Number INT NOT NULL
);

create table Matchs(
MatchId VARCHAR(10) PRIMARY KEY,
MatchName VARCHAR(100) NOT NULL,
MatchDate DATE,
Stadium VARCHAR(100)
);

CREATE TABLE MatchPerformance (
    PlayerId VARCHAR(10),
    MatchId VARCHAR(10),
    MinutesPlayed INT,
    Goals INT DEFAULT 0,
    CONSTRAINT PK_MatchPerformance PRIMARY KEY (PlayerId, MatchId),
    CONSTRAINT FK_MatchPerformance_Players FOREIGN KEY (PlayerId) REFERENCES Players(PlayerId),
    CONSTRAINT FK_MatchPerformance_Matchs FOREIGN KEY (MatchId) REFERENCES Matchs(MatchId)
);

INSERT INTO Players (MaCT, HoTen, NgaySinh, ViTri, SoAo) 
VALUES 
    ('CT01', 'Dang Van Lam', '1993-08-13', 'ThuMon', 1),
    ('CT02', 'Que Ngoc Hai', '1993-05-15', 'HauVe', 3),
    ('CT03', 'Nguyen Quang Hai', '1997-04-12', 'TienVe', 19),
    ('CT04', 'Nguyen Tien Linh', '1997-10-20', 'TienDao', 22),
    ('CT05', 'Do Hung Dung', '1993-09-08', 'TienVe', 8);

INSERT INTO Matchs (MaTD, TenTD, NgayThiDau, SanVanDong) 
VALUES 
    ('TD01', 'Viet Nam - Thai Lan', '2023-01-13', 'My Dinh'),
    ('TD02', 'Viet Nam - Indonesia', '2023-01-09', 'My Dinh'),
    ('TD03', 'Viet Nam - Malaysia', '2022-12-27', 'My Dinh');

INSERT INTO MatchPerformance (MaCT, MaTD, SoPhutThiDau, SoBanThang) 
VALUES 
    ('CT01', 'TD01', 90, 0),
    ('CT03', 'TD01', 85, 1),
    ('CT04', 'TD01', 90, 1),
    ('CT02', 'TD02', 90, 0),
    ('CT04', 'TD02', 70, 2),
    ('CT03', 'TD03', 90, 1),
    ('CT05', 'TD03', 60, 0);
    
UPDATE TRANDAU
SET SanVanDong = 'Thammasat'
WHERE MaTD = 'TD01';

UPDATE KETQUA
SET SoBanThang = 3
WHERE MaCT = 'CT04' AND MaTD = 'TD02';

DELETE FROM KETQUA
WHERE MaCT = 'CT05' AND MaTD = 'TD03';

SELECT PlayerId, FullName, Position
FROM PLAYERS
WHERE Position = 'TienDao';

SELECT MatchName, MatchDate
FROM MATCHES
WHERE Stadium = 'My Dinh';

SELECT PlayerId, MatchId, Goals
FROM MATCH_DETAILS
WHERE Goals >= 1;

SELECT PlayerId, FullName, Position
FROM PLAYERS
WHERE FullName LIKE '%Hai%';

SELECT *
FROM MATCH_DETAILS
ORDER BY MinutesPlayed DESC;

SELECT *
FROM PLAYERS
ORDER BY BirthDate ASC
LIMIT 2;

SELECT MatchId, SUM(Goals) AS TotalGoals
FROM MATCH_DETAILS
GROUP BY MatchId;

SELECT Position, COUNT(PlayerId) AS NumberOfPlayer
FROM PLAYERS
GROUP BY Position;

SELECT PlayerId
FROM MATCH_DETAILS
GROUP BY PlayerId
HAVING COUNT(MatchId) >= 2;










