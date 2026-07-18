USE [FIFA2026]
GO

--JOINS

--SoldOut Report
SELECT M.MatchID, HT.TeamName, AT.TeamName, T.SeatNumber, T.Price
FROM Matches M
INNER JOIN Team HT ON M.HomeTeamID = HT.TeamID
INNER JOIN Team AT ON M.AwayTeamID = AT.TeamID
INNER JOIN Ticket T ON M.MatchID = T.MatchID;

--Empty Stadium Check
SELECT S.StadiumName, M.MatchID, M.MatchDate
FROM Stadium S
LEFT OUTER JOIN Matches M ON S.StadiumID = M.MatchID
ORDER BY M.MatchID DESC; 
-- If MatchID is NULL, that stadium has no scheduled games!

--The Ghost Ticket Audit
SELECT T.TicketID, T.SeatNumber, F.FanName, B.BookingDate
FROM Fan F
JOIN Booking B ON F.FanID = B.FanID
RIGHT OUTER JOIN Ticket T ON B.TicketID = T.TicketID;
-- Shows all tickets, even the ones still available for sale.

--MATCH DAY OVERVIEW
SELECT M.MatchID, S.StadiumName, C.CityName, M.MatchDate
FROM Matches M
JOIN Stadium S ON M.StadiumID = S.StadiumID
JOIN City C ON S.CityID = C.CityID;

--THE SCOREBOARD 
SELECT M.MatchID, HT.TeamName AS Home, M.HomeScore, M.AwayScore, AT.TeamName AS Away
FROM Matches M
JOIN Team HT ON M.HomeTeamID = HT.TeamID
JOIN Team AT ON M.AwayTeamID = AT.TeamID;

--TEAM PERSONNEL LIST
SELECT T.TeamName, C.CoachName, P.PlayerName, P.Position
FROM Team T
JOIN Coach C ON T.TeamID = C.TeamID
JOIN Player P ON T.TeamID = P.TeamID
WHERE T.TeamName = 'South Africa';

--The Data Integrity Map
SELECT T.TeamName, C.CoachName
FROM Team T
FULL OUTER JOIN Coach C ON T.TeamID = C.TeamID;

--FAN ATTENDANCE REPORT 
SELECT F.FanName, HT.TeamName AS Home, AT.TeamName AS Away, TK.SeatNumber, TK.Price
FROM Booking B
JOIN Fan F ON B.FanID = F.FanID
JOIN Ticket TK ON B.TicketID = TK.TicketID
JOIN Matches M ON TK.MatchID = M.MatchID
JOIN Team HT ON M.HomeTeamID = HT.TeamID
JOIN Team AT ON M.AwayTeamID = AT.TeamID;

--Stadium Revenue Summary
SELECT S.StadiumName, SUM(TK.Price) AS TotalRevenue
FROM Stadium S
JOIN Matches M ON S.StadiumID = M.StadiumID
JOIN Ticket TK ON M.MatchID = TK.MatchID
GROUP BY S.StadiumName;

--SUBQUERIES

--Find High-Capacity Stadiums
SELECT StadiumName, Capacity
FROM Stadium
WHERE Capacity > (SELECT AVG(Capacity) FROM Stadium);

--Identity Teams with No Matches
SELECT TeamName 
FROM Team 
WHERE TeamID NOT IN (SELECT HomeTeamID FROM Matches)
AND TeamID NOT IN (SELECT AwayTeamID FROM Matches);

--List the Most Expensive Ticket(Fan who bought the most expensive ticket)
SELECT FanName 
FROM Fan 
WHERE FanID = (
    SELECT TOP 1 FanID 
    FROM Booking 
    WHERE TicketID = (SELECT TOP 1 TicketID FROM Ticket ORDER BY Price DESC)
);

--Correlated Subquery Player count per Team
SELECT TeamName, 
    (SELECT COUNT(*) FROM Player P WHERE P.TeamID = T.TeamID) AS SquadSize
FROM Team T;

--Find Matches with Above-Average Scoring
SELECT MatchID, (HomeScore + AwayScore) AS TotalGoals
FROM Matches
WHERE (HomeScore + AwayScore) > (
    SELECT AVG(HomeScore + AwayScore) FROM Matches
);

--Percentage of Capacity
SELECT StadiumName, Capacity, 
       (Capacity * 100.0 / (SELECT SUM(Capacity) FROM Stadium)) AS PctOfTotal
FROM Stadium;

--Top Scorer Team
SELECT TeamName 
FROM Team 
WHERE TeamID IN (
    SELECT HomeTeamID FROM Matches WHERE HomeScore > (SELECT AVG(HomeScore) FROM Matches)
);