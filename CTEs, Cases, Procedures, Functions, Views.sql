USE [FIFA2026]
GO

--CTEs
--Simple CTE
WITH AllTournamentStrikers AS(
 
 SELECT p.PlayerID, p.PlayerName, p.Position, p.JerseyNumber, t.TeamID, t.TeamName
 FROM Player p
 INNER JOIN Team t ON p.TeamID = t.TeamID
 WHERE Position IN ('Left Forward', 'Centre Forward', 'Right Forward')

)
SELECT * 
FROM AllTournamentStrikers


--CTE with a sub-query
WITH StadiumStats AS(

SELECT s.StadiumName, s.Capacity, 
	   (SELECT COUNT(*) FROM Matches m WHERE m.StadiumID = s.StadiumID) AS MatchesPlayedAtStadium
FROM Stadium s

)
SELECT * 
FROM StadiumStats
WHERE MatchesPlayedAtStadium > 0


--Recursive CTE 
DECLARE @sID INT = 2 --you can change the stadium ID so that you get the corresponding Capacity
DECLARE @MaxCap INT = (SELECT Capacity FROM [dbo].[Stadium] WHERE StadiumID = @sID);

WITH SeatGenerator AS (
    
    SELECT 1 AS SeatNum
    UNION ALL
    
    SELECT SeatNum + 1
    FROM SeatGenerator
    WHERE SeatNum < @MaxCap
)
SELECT 
    (SELECT StadiumName FROM [dbo].[Stadium] WHERE StadiumID = @sID) AS Stadium,
    'Seat-' + CAST(SeatNum AS VARCHAR) AS SeatLabel
FROM SeatGenerator
OPTION (MAXRECURSION 0) --I used this to basically allow the recursive loop to go over the default recursive loop limit of 100
GO

--Searched CASE
SELECT StadiumName, Capacity,
	CASE 
		WHEN Capacity >= 60000 THEN 'Finals Venue'
		WHEN Capacity >=40000 THEN 'Major Venue'
		ELSE 'Small Venue'
	END AS StadiumVenueType
FROM Stadium
GO

SELECT TicketID, SeatNumber, Price,
	CASE
		WHEN Price > 500 THEN 'Premium Seat'
		WHEN Price BETWEEN 200 AND 500 THEN 'Standard Seat'
		ELSE 'Economy Seat'
	END AS SeatTypePriceCategory
FROM Ticket
GO
--Simple CASE
SELECT PlayerName, Position, JerseyNumber,
	CASE Position
		WHEN 'Centre Forward' THEN 'CF'
		WHEN 'Left Winger' THEN 'LW'
		WHEN 'Right Winger' THEN 'RW'
		WHEN 'Central Midfielder' THEN 'CM'
		ELSE 'Non-forward Position'
	END AS PositionTypes
FROM Player
GO

--Procedures
--1)Adding a new fan
CREATE PROCEDURE sp_AddNewFan @name VARCHAR(100), @email VARCHAR(100)
AS
BEGIN
	INSERT INTO Fan(FanName, Email)
	VALUES (@name, @email)
END
GO

--2)Updating match scores
CREATE PROCEDURE sp_UpdateScore @mID INT, @hScore INT, @aScore INT
AS
BEGIN
	UPDATE Matches
	SET HomeScore = @hScore, AwayScore = @aScore
	WHERE MatchID = @mID
END
GO
--3) Deleting bookings
CREATE PROCEDURE sp_DeleteBooking @bookID INT
AS
BEGIN
	DELETE FROM Booking
	WHERE BookingID = @bookID
END
GO

--Functions
--Scalar-Valued Function
--Checking the revenue made from every match's ticket sales
CREATE FUNCTION fn_MatchRevenue (@mID INT)
RETURNS DECIMAL(10,2)
AS
BEGIN
	RETURN (
			SELECT SUM(Price) AS TotalTicketRevenue
			FROM Ticket t
			WHERE t.MatchID = @mID
			GROUP BY MatchID
			)
END
GO

PRINT 'The total revenue made for the match is: '+ CAST([dbo].[fn_MatchRevenue](17) AS VARCHAR(10))
GO
--Multi-Statement Table-Valued Function
--Gives table with information regarding who won a specific match
CREATE FUNCTION fn_CheckMatchStats (@mID INT)
RETURNS @MatchSummaryTable TABLE (MatchID INT, HomeTeam VARCHAR(50), AwayTeam VARCHAR(50), HomeScore INT, AwayScore INT, MatchWinner VARCHAR(15))
AS
BEGIN
	INSERT INTO @MatchSummaryTable
	SELECT  m.MatchID, t1.TeamName, t2.TeamName, m.HomeScore, m.AwayScore, 
	CASE
		WHEN HomeScore > AwayScore THEN 'Home Win'
		WHEN AwayScore > HomeScore THEN 'Away Win'
		ELSE 'Draw'
	END AS MatchWinner
FROM Matches m
INNER JOIN Team t1 ON m.HomeTeamID = t1.TeamID
INNER JOIN Team t2 ON m.AwayTeamID = t2.TeamID
WHERE m.MatchID = @mID
RETURN 
END
GO

SELECT * FROM [dbo].[fn_CheckMatchStats](5)
GO

--Inline Table Valued Function
--Finds the fans who booked a ticket for a specific match
CREATE FUNCTION fn_FansByMatch(@mID INT)
RETURNS TABLE
AS
	RETURN (
			SELECT f.FanName, f.Email, b.BookingDate, t.SeatNumber
			FROM Fan f
			INNER JOIN Booking b ON f.FanID = b.FanID
			INNER JOIN Ticket t ON b.TicketID = t.TicketID
			WHERE t.MatchID = @mID
			)
GO
SELECT * FROM [dbo].[fn_FansByMatch](1)
GO

--Views
--View full match schedule and team names
CREATE VIEW vw_FullSchedule 
AS
SELECT m.MatchID, m.MatchDate, m.Stage, t1.TeamName AS HomeTeam, t2.TeamName AS AwayTeam, 
	   s.StadiumName, s.Capacity

FROM Matches m
INNER JOIN Team t1 ON m.HomeTeamID = t1.TeamID
INNER JOIN Team t2 ON m.AwayTeamID = t2.TeamID
INNER JOIN Stadium s ON m.StadiumID = s.StadiumID
GO

--View team roster
CREATE VIEW vw_TeamRoster
AS
SELECT c.CountryID, c.CountryName, t.TeamID, t.TeamName, t.GroupName, p.PLayerID, p.PlayerName, p.Position, p.JerseyNumber
FROM COUNTRY c
INNER JOIN Team t ON c.CountryID = t.CountryID
INNER JOIN  Player p ON t.TeamID = p.TeamID 
GO

--Views coach and team
CREATE VIEW vw_TeamAndLeadership
AS
SELECT t.TeamName, t.GroupName, c.CoachName
FROM Team t
INNER JOIN Coach c 
ON t.TeamID = c.TeamID
GO