CREATE DATABASE FIFA2026
ON PRIMARY
  (
    NAME = FIFA2026_Data1,
    FILENAME = 'C:\data\FIFA2026_DATA1.mdf',
    SIZE = 10MB,
    MAXSIZE = 25GB,
    FILEGROWTH = 2MB
  ),

  FILEGROUP SECONDARY
  (
    NAME = FIFA2026_Data2,
    FILENAME = 'C:\data\FIFA2026_DATA2.ndf',
    SIZE = 10MB,
    MAXSIZE = 25GB,
    FILEGROWTH = 2MB
  )

  LOG ON 
  (
    NAME = FIFA2026_Log1,
    FILENAME = 'C:\data\FIFA2026_Log1.1df',
    SIZE = 10MB,
    MAXSIZE = 25MB,
    FILEGROWTH = 2MB
  );
  GO

  USE FIFA2026
  GO

  DROP TABLE IF EXISTS City;
  DROP TABLE IF EXISTS COUNTRY;
  DROP TABLE IF EXISTS Player;
  DROP TABLE IF EXISTS Team;
  DROP TABLE IF EXISTS Stadium;
  DROP TABLE IF EXISTS Coach;
  DROP TABLE IF EXISTS Matches;
  DROP TABLE IF EXISTS Ticket;
  DROP TABLE IF EXISTS Fan;
  DROP TABLE IF EXISTS Booking;

  CREATE TABLE COUNTRY
  (
    CountryID INT PRIMARY KEY,
    CountryName VARCHAR(20)
  );

  CREATE TABLE City
  (
    CityID INT PRIMARY KEY,
    CountryID INT,
    CityName VARCHAR(50),
    FOREIGN KEY (CountryID) REFERENCES COUNTRY(CountryID)
  );

  CREATE TABLE Stadium
  (
    StadiumID INT PRIMARY KEY,
    CityID INT,
    StadiumName VARCHAR(50),
    Capacity INT
    FOREIGN KEY (CityID) REFERENCES City(CityID)
  )

  ALTER TABLE [dbo].[Stadium] 
  ADD StadiumName VARCHAR(50)

  CREATE TABLE Team 
  (
    TeamID INT PRIMARY KEY,
    CountryID INT,
    TeamName VARCHAR(50),
    GroupName CHAR(1)
    FOREIGN KEY (CountryID) REFERENCES Country(CountryID)
  )

  CREATE TABLE Player
  (
    PLayerID INT PRIMARY KEY,
    TeamID INT,
    PlayerName VARCHAR(50),
    Position VARCHAR(50),
    JerseyNumber INT,
    FOREIGN KEY (TeamID) REFERENCES Team(TeamID)
  )

  CREATE TABLE Coach 
  (
    CoachID INT PRIMARY KEY,
    TeamID INT,
    CoachName VARCHAR(50)
    FOREIGN KEY (TeamID) REFERENCES Team(TeamID)
  )

  CREATE TABLE Matches
  (
    MatchID INT PRIMARY KEY,
    StadiumID INT NOT NULL,
    HomeTeamID INT NOT NULL,
    AwayTeamID INT NOT NULL,
    HomeScore INT DEFAULT 0,
    AwayScore INT DEFAULT 0,
    MatchDate DATETIME NOT NULL,
    Stage VARCHAR(50) NOT NULL, 
    FOREIGN KEY (StadiumID) REFERENCES Stadium(StadiumID),
    FOREIGN KEY (HomeTeamID) REFERENCES Team(TeamID),
    FOREIGN KEY (AwayTeamID) REFERENCES Team(TeamID),

   CHECK (HomeTeamID <> AwayTeamID),
   CHECK (HomeScore >= 0 AND AwayScore >= 0),
   CHECK (Stage IN ('Group Stage', 'Round of 32', 'Round of 16', 'Quarter Final', 'Semi Final', 'Final'))
  )

  CREATE TABLE Ticket
  (
    TicketID INT PRIMARY KEY,
    MatchID INT,
    SeatNumber VARCHAR(10),
    Price DECIMAL(10,2),
    FOREIGN KEY (MatchID) REFERENCES MATCHES(MatchID)
  )

  CREATE TABLE Fan
  (
    FanID INT PRIMARY KEY,
    FanName VARCHAR(50),
    Email VARCHAR(50),
  )

  ALTER TABLE [dbo].[Fan]
  ALTER COLUMN FanName VARCHAR(50) 
  ALTER TABLE [dbo].[Fan]
  ALTER COLUMN Email VARCHAR(50)

  CREATE TABLE Booking
  (
    BookingID INT PRIMARY KEY,
    TicketID INT,
    FanID INT,
    BookingDate DATETIME,
    FOREIGN KEY (TicketID) REFERENCES Ticket(TicketID),
    FOREIGN KEY (FanID) REFERENCES Fan(FanID),
  )

  INSERT INTO COUNTRY VALUES
  (1, 'Brazil'),
  (2, 'Germany'),
  (3, 'South Africa'),
  (4, 'United States'),
  (5, 'Canada'),
  (6, 'Mexico'),
  (7, 'Senegal'),
  (8, 'Morocco'),
  (9, 'Haiti'),
  (10, 'Algeria'),
  (11, 'Egypt'),
  (12, 'Iran'),
  (13, 'Ghana'),
  (14, 'Scotland'),
  (15, 'Japan'),
  (16, 'Korea Republic'),
  (17, 'Paraguay'),
  (18, 'Saudi Arabia'),
  (19, 'France'),
  (20, 'Croata'),
  (21, 'Australia'),
  (22, 'Qatar'),
  (23, 'Tunisia'),
  (24, 'Uzbekistan'),
  (25, 'Spain'),
  (26, 'England'),
  (27, 'Portugal'),
  (28, 'Netherlands'),
  (29, 'Belgium'),
  (30, 'Carbo Verde'),
  (31, 'Norway'),
  (32, 'Switzerland'),
  (33, 'Ecuador'),
  (34, 'Cote Divoire'),
  (35, 'Curacao'),
  (36, 'New Zealand'),
  (37, 'Argentina'),
  (38, 'Uruguay'),
  (39, 'Colombia'),
  (40, 'Austria'),
  (41, 'Jordan'),
  (42, 'Panama')
  

INSERT INTO City VALUES
(1, 5, 'Toront'),
(2, 5, 'Vancouver'),
(3, 6, 'Guadalajara'),
(4, 6,'Mexico City'),
(5, 6, 'Monterrey'),
(6, 4, 'Atlanta'),
(7, 4, 'Boston'),
(8, 4, 'Dallas'),
(9, 4, 'Houston'),
(10, 4, 'Kansas City'),
(11, 4, 'Los Angeles'),
(12, 4, 'Miami'),
(13, 4, 'New York New Jersey'),
(14, 4, 'Philadelphia'),
(15, 4, 'San Francisco Bay Area'),
(16, 4, 'Seattle')

ALTER TABLE [dbo].[City]
ALTER COLUMN CityName VARCHAR(50)
SELECT * FROM [dbo].[City]
INSERT INTO [dbo].[City] (CityID, CountryID, CityName)
VALUES (15, 4, 'San Francisco Bay Area')

INSERT INTO [dbo].[Stadium] (StadiumID, CityID, StadiumName, Capacity) VALUES
(1, 1, 'Toronyto Stadium', 82500),
(2, 2, 'BC Place Vancouver', 70000),
(3, 3, 'Estadio Guadalajar', 48000),
(4, 4, 'Mexico City Stadium', 83000),
(5, 5, 'Estadio Monterrey', 53500),
(6, 6, 'Atlanta Stadium', 75000),
(7, 7, 'Boston Stadium', 65000),
(8, 8, 'Dallas Stadium', 94000),
(9, 9, 'Huston Stadium', 72000),
(10, 10, 'Kansas City Stadium', 73000),
(11, 11, 'Los Angeles Stadium', 70000),
(12, 12, 'Miami Stadium', 65000),
(13, 13, 'New York Jersey Stadium', 82500),
(14, 14, 'Philadelphia', 65000),
(15, 15, 'San Francisco Bay Area Stadium', 71000),
(16, 16, 'Seattle Stadium', 69000)

SELECT * FROM [dbo].[Stadium]

INSERT INTO [dbo].[Team] VALUES
  (1, 1, 'Brazil', 'C'),
  (2, 2, 'Germany', 'E'),
  (3, 3, 'South Africa', 'A'),
  (4, 4, 'United States', 'D'),
  (5, 5, 'Canada', 'B'),
  (6, 6, 'Mexico', 'A'),
  (7, 7, 'Senegal', 'I'),
  (8, 8, 'Morocco', 'C'),
  (9, 9, 'Haiti', 'C'),
  (10, 10, 'Algeria', 'J'),
  (11, 11, 'Egypt', 'G'),
  (12, 12, 'Iran', 'G'),
  (13, 13, 'Ghana', 'L'),
  (14, 14, 'Scotland', 'C'),
  (15, 15, 'Japan', 'F'),
  (16, 16,  'Korea Republic', 'A'),
  (17, 17, 'Paraguay', 'D'),
  (18, 18, 'Saudi Arabia', 'H'),
  (19, 19, 'France', 'I'),
  (20, 20, 'Croata', 'L'),
  (21, 21,  'Australia', 'D'),
  (22, 22,  'Qatar', 'B'),
  (23, 23,  'Tunisia', 'F'),
  (24, 24, 'Uzbekistan', 'K'),
  (25, 25, 'Spain', 'H'),
  (26, 26, 'England', 'L'),
  (27, 27, 'Portugal', 'K'),
  (28, 28, 'Netherlands', 'F'),
  (29, 29, 'Belgium', 'G'),
  (30, 30, 'Carbo Verde', 'H'),
  (31, 31, 'Norway', 'I'),
  (32, 32, 'Switzerland', 'B'),
  (33, 33, 'Ecuador', 'E'),
  (34, 34, 'Cote Divoire', 'E'),
  (35, 35, 'Curacao', 'E'),
  (36, 36, 'New Zeakand', 'G'),
  (37, 37, 'Argentina', 'J'),
  (38, 38, 'Uruguay', 'H'),
  (39, 39, 'Colombia', 'K'),
  (40, 40, 'Austria', 'J'),
  (41, 41, 'Jordan', 'J'),
  (42, 42, 'Panama', 'L')
  
INSERT INTO [dbo].[Player] VALUES
--France Team
(1, 19, 'Lucas Chevalier', 'Goalkeeper', 23),
(2, 19, 'Mike Maignan', 'Goalkeeper', 16),
(3, 19, 'Brice Sambe', 'Goalkeeper', 1),
(4, 19, 'Dayot Uoamecano', 'Centre-Back', 4),
(5, 19, 'Ibrahima Konate', 'Centre-Back', 15),
(6, 19, 'Maxence Lacroix', 'Centre-Back', 17),
(7, 19, 'Pierre Kalulu', 'Centre-Back', 5),
(8, 19, 'Theo Hernandez', 'Left-Back', 22),
(9, 19, 'Lucas Hernandez', 'Left-Back', 21),
(10, 19, 'Lucas Digne', 'Left-Back', 3),
(11, 19, 'Malo Gusto', 'Right-Back', 2),
(12, 19, 'Aurelien Tchouameni', 'Defensive Midfield', 8),
(13, 19, 'NGolo Kante', 'Defensive Midfield', 13),
(14, 19, 'Warren Zaire-Emery', 'Central Midfeild', 18),
(15, 19, 'Eduardo Camavinga', 'Central Midfeild', 6),
(16, 19, 'Adrien Rabiot', 'Central Midfeild', 14),
(17, 19, 'Ryan Cherki', 'Attacking Midfeild', 24),
(18, 19, 'Michael Olise', 'Right Winger', 11),
(19, 19, 'Desire Doue', 'Right Winger', 20),
(20, 19, 'Maghnes Akliouche', 'Right Winger', 25),
(21, 19, 'Kylian Mbappe', 'Centre Forward', 10),
(22, 19, 'Ousmane Dembele', 'Centre Forward', 7),
(23, 19, 'Hugo Ekitike', 'Centre Forward', 22),
(24, 19, 'Marcus Thuram', 'Centre Forward', 9),
(25, 19, 'Randal Kolo Muani', 'Centre Forward', 12),

--South Africa Team
(26, 3, 'Sipho Chaine', 'Goalkeeper', 16),
(27, 3, 'Ronwen Williams', 'Goalkeeper', 1),
(28, 3, 'Ricardo Goss', 'Goalkeeper', 22),
(29, 3, 'Ime Okon', 'Centre-Back', 24),
(30, 3, 'Khulumani Ndamane', 'Centre-Back', 3),
(31, 3, 'Aubrey Modiba', 'Left-Back', 6),
(32, 3, 'Mbekezeli Mbokazi', 'Centre-Back', 14),
(33, 3, 'Samukelo kabini', 'Left-Back', 18),
(34, 3, 'Nkosinathi Sibisi', 'Centre-Back', 19),
(35, 3, 'Khuliso Mudau', 'Right-Back', 20),
(36, 3, 'Thabang Matuludi', 'Right-Back', 25),
(37, 3, 'Themba Zwane', 'Attacking Midfeild', 27),
(38, 3, 'Mohau Nkota', 'Attacking Midfeild', 11),
(39, 3, 'Teboho Mokoena', 'Defensive Midfeild', 4),
(40, 3, 'Thalente Mbatha', 'Central Midfeild', 5),
(41, 3, 'Yaya Sithole', 'Central Midfeild', 13),
(42, 3, 'Bongokuhle Hlongwane', 'Right Forward', 10),
(43, 3, 'Thapelo Maseko', 'Left Forward', 15),
(44, 3, 'Oswin Appollis', 'Left Forward', 7),
(45, 3, 'Tshepang Moremi', 'Left Forward', 8),
(46, 3, 'Lyle Foster', 'Centre Forward', 9),
(47, 3, 'Relebohile Mofokeng', 'Left Forward', 10),
(48, 3, 'Evidence Makgopa', 'Centre Forward', 30),

--Iran Team
(49, 12, 'Alireza Beiranvand', 'Goalkeeper', 1),
(50, 12, 'Payam Niazmand', 'Goalkeeper', 12),
(51, 12, 'Hossein Hosseini', 'Goalkeeper', 22),
(52, 12, 'Mohammadreza Akhbari', 'Goalkeeper', 30),
(53, 12, 'Hossein Kanaani', 'Centre Back', 13),
(54, 12, 'Mohammadamin Hazbavi', 'Centre Back', 15),
(55, 12, 'Majid Hosseini', 'Centre Back', 19),
(56, 12, 'Ali Nemati', 'Centre Back', 3),
(57, 12, 'Shoja Khalilzadeh', 'Centre Back', 5),
(58, 12, 'Milad Mohammadi', 'Left Back', 23),
(59, 12, 'Arya Yousefi', 'Right Back', 2),
(60, 12, 'Danial Esmaeilifar', 'Right Back', 21),
(61, 12, 'Saeid Ezatolahi', 'Defensive Midfielder', 6),
(62, 12, 'Saman Ghoddos', 'Attacking Midfielder', 14),
(63, 12, 'Omid Noorafkan', 'Central Midfielder', 7),
(64, 12, 'Mohammad Karimi', 'Central Midfielder', 18),
(65, 12, 'Mehdi Ghayedi', 'Left Winger', 10),
(66, 12, 'Mohammad Mohebi', 'Left Winger', 25),
(67, 12, 'Alireza Koushki', 'Left Winger', 17),
(68, 12, 'Mehdi Hashemnejad', 'Right Winger', 24),
(69, 12, 'Mohammad Omri', 'Right Winger', 18),
(70, 12, 'Mehdi Tikdari', 'Right Winger', 28),
(71, 12, 'Mehdi Taremi', 'Centre Forward', 9),
(72, 12, 'Sardar Azmoun', 'Centre Forward', 20),
(73, 12, 'Amirhossein Hosseinzadeh', 'Centre Forward', 11),
(74, 12, 'Ali Alipour', 'Centre Forward', 16),

--Brazil Team
(75, 1, 'Alisson Becker', 'Goalkeeper', 1),
(76, 1, 'Ederson Moraes', 'Goalkeeper', 23),
(77, 1, 'Weverton Pereira', 'Goalkeeper', 12),
(78, 1, 'Marquinhos', 'Centre Back', 4),
(79, 1, 'Eder Militao', 'Centre Back', 3),
(80, 1, 'Gabriel Magalhaes', 'Centre Back', 14),
(81, 1, 'Bremer', 'Centre Back', 15),
(82, 1, 'Danilo', 'Right Back', 2),
(83, 1, 'Yan Couto', 'Right Back', 13),
(84, 1, 'Renan Lodi', 'Left Back', 6),
(85, 1, 'Guilherme Arana', 'Left Back', 16),
(86, 1, 'Casemiro', 'Defensive Midfielder', 5),
(87, 1, 'Bruno Guimaraes', 'Central Midfielder', 8),
(88, 1, 'Lucas Paqueta', 'Attacking Midfielder', 7),
(89, 1, 'Joao Gomes', 'Central Midfielder', 17),
(90, 1, 'Andre', 'Defensive Midfielder', 18),
(91, 1, 'Vinicius Junior', 'Left Winger', 10),
(92, 1, 'Rodrygo', 'Right Winger', 11),
(93, 1, 'Raphinha', 'Right Winger', 19),
(94, 1, 'Gabriel Martinelli', 'Left Winger', 20),
(95, 1, 'Antony', 'Right Winger', 21),
(96, 1, 'Neymar Jr', 'Centre Forward', 9),
(97, 1, 'Richarlison', 'Centre Forward', 22),
(98, 1, 'Pedro', 'Centre Forward', 25),

--Spain Team
(99, 25, 'Unai Simon', 'Goalkeeper', 1),
(100, 25, 'David Raya', 'Goalkeeper', 23),
(101, 25, 'Kepa Arrizabalaga', 'Goalkeeper', 13),
(102, 25, 'Aymeric Laporte', 'Centre Back', 14),
(103, 25, 'Pau Torres', 'Centre Back', 4),
(104, 25, 'Robin Le Normand', 'Centre Back', 3),
(105, 25, 'Dani Carvajal', 'Right Back', 2),
(106, 25, 'Jesus Navas', 'Right Back', 22),
(107, 25, 'Jordi Alba', 'Left Back', 18),
(108, 25, 'Alejandro Balde', 'Left Back', 12),
(109, 25, 'Rodri', 'Defensive Midfielder', 16),
(110, 25, 'Pedri', 'Central Midfielder', 8),
(111, 25, 'Gavi', 'Central Midfielder', 9),
(112, 25, 'Dani Olmo', 'Attacking Midfielder', 10),
(113, 25, 'Mikel Merino', 'Central Midfielder', 6),
(114, 25, 'Ferran Torres', 'Right Winger', 11),
(115, 25, 'Yeremy Pino', 'Right Winger', 21),
(116, 25, 'Nico Williams', 'Left Winger', 17),
(117, 25, 'Marco Asensio', 'Right Winger', 7),
(118, 25, 'Alvaro Morata', 'Centre Forward', 19),
(119, 25, 'Joselu', 'Centre Forward', 20),
(120, 25, 'Gerard Moreno', 'Centre Forward', 15),

--Portugal Team
(121, 27, 'Diogo Costa', 'Goalkeeper', 1),
(122, 27, 'Rui Patricio', 'Goalkeeper', 12),
(123, 27, 'Jose Sa', 'Goalkeeper', 22),
(124, 27, 'Ruben Dias', 'Centre Back', 4),
(125, 27, 'Pepe', 'Centre Back', 3),
(126, 27, 'Antonio Silva', 'Centre Back', 14),
(127, 27, 'Goncalo Inacio', 'Centre Back', 2),
(128, 27, 'Joao Cancelo', 'Right Back', 20),
(129, 27, 'Diogo Dalot', 'Right Back', 5),
(130, 27, 'Nuno Mendes', 'Left Back', 19),
(131, 27, 'Raphael Guerreiro', 'Left Back', 13),
(132, 27, 'Ruben Neves', 'Defensive Midfielder', 18),
(133, 27, 'Joao Palhinha', 'Defensive Midfielder', 6),
(134, 27, 'Bruno Fernandes', 'Attacking Midfielder', 8),
(135, 27, 'Bernardo Silva', 'Central Midfielder', 10),
(136, 27, 'Vitinha', 'Central Midfielder', 23),
(137, 27, 'Rafael Leao', 'Left Winger', 17),
(138, 27, 'Joao Felix', 'Second Striker', 11),
(139, 27, 'Diogo Jota', 'Left Winger', 21),
(140, 27, 'Pedro Neto', 'Right Winger', 7),
(141, 27, 'Francisco Conceicao', 'Right Winger', 16),
(142, 27, 'Cristiano Ronaldo', 'Centre Forward', 9),
(143, 27, 'Goncalo Ramos', 'Centre Forward', 26),
(144, 27, 'Andre Silva', 'Centre Forward', 15),

--Morocco Team
(145, 8, 'Yassine Bounou', 'Goalkeeper', 1),
(146, 8, 'Munir Mohamedi', 'Goalkeeper', 12),
(147, 8, 'Ahmed Reda Tagnaouti', 'Goalkeeper', 22),
(148, 8, 'Romain Saiss', 'Centre Back', 6),
(149, 8, 'Nayef Aguerd', 'Centre Back', 5),
(150, 8, 'Achraf Dari', 'Centre Back', 20),
(151, 8, 'Jawad El Yamiq', 'Centre Back', 18),
(152, 8, 'Achraf Hakimi', 'Right Back', 2),
(153, 8, 'Noussair Mazraoui', 'Left Back', 3),
(154, 8, 'Yahia Attiyat Allah', 'Left Back', 25),
(155, 8, 'Sofyan Amrabat', 'Defensive Midfielder', 4),
(156, 8, 'Azzedine Ounahi', 'Central Midfielder', 8),
(157, 8, 'Selim Amallah', 'Attacking Midfielder', 15),
(158, 8, 'Bilal El Khannouss', 'Central Midfielder', 23),
(159, 8, 'Hakim Ziyech', 'Right Winger', 7),
(160, 8, 'Sofiane Boufal', 'Left Winger', 17),
(161, 8, 'Abde Ezzalzouli', 'Left Winger', 16),
(162, 8, 'Amine Harit', 'Attacking Midfielder', 10),
(163, 8, 'Youssef En-Nesyri', 'Centre Forward', 19),
(164, 8, 'Ayoub El Kaabi', 'Centre Forward', 9),
(165, 8, 'Abderrazak Hamdallah', 'Centre Forward', 11),
(166, 2, 'Manuel Neuer', 'Goalkeeper', 1),
(167, 2, 'Marc-Andre ter Stegen', 'Goalkeeper', 22),
(168, 2, 'Kevin Trapp', 'Goalkeeper', 12),
(169, 2, 'Antonio Rudiger', 'Centre Back', 2),
(170, 2, 'Niklas Sule', 'Centre Back', 15),
(171, 2, 'Jonathan Tah', 'Centre Back', 4),
(172, 2, 'Nico Schlotterbeck', 'Centre Back', 5),
(173, 2, 'Joshua Kimmich', 'Right Back', 6),
(174, 2, 'Benjamin Henrichs', 'Right Back', 16),
(175, 2, 'David Raum', 'Left Back', 3),
(176, 2, 'Robin Gosens', 'Left Back', 20),
(177, 2, 'Ilkay Gundogan', 'Central Midfielder', 8),
(178, 2, 'Leon Goretzka', 'Central Midfielder', 18),
(179, 2, 'Jamal Musiala', 'Attacking Midfielder', 10),
(180, 2, 'Florian Wirtz', 'Attacking Midfielder', 7),
(181, 2, 'Emre Can', 'Defensive Midfielder', 21),
(182, 2, 'Leroy Sane', 'Right Winger', 19),
(183, 2, 'Serge Gnabry', 'Right Winger', 11),
(184, 2, 'Kai Havertz', 'Forward', 13),
(185, 2, 'Julian Brandt', 'Attacking Midfielder', 17),
(186, 2, 'Niclas Fullkrug', 'Centre Forward', 9),
(187, 2, 'Timo Werner', 'Centre Forward', 14),
(188, 2, 'Karim Adeyemi', 'Forward', 23),

--Argentina Team
(189, 37, 'Emiliano Martinez', 'Goalkeeper', 23),
(190, 37, 'Franco Armani', 'Goalkeeper', 1),
(191, 37, 'Geronimo Rulli', 'Goalkeeper', 12),
(192, 37, 'Cristian Romero', 'Centre Back', 13),
(193, 37, 'Nicolas Otamendi', 'Centre Back', 19),
(194, 37, 'Lisandro Martinez', 'Centre Back', 25),
(195, 37, 'German Pezzella', 'Centre Back', 6),
(196, 37, 'Nahuel Molina', 'Right Back', 26),
(197, 37, 'Gonzalo Montiel', 'Right Back', 4),
(198, 37, 'Marcos Acuna', 'Left Back', 8),
(199, 37, 'Nicolas Tagliafico', 'Left Back', 3),
(200, 37, 'Rodrigo De Paul', 'Central Midfielder', 7),
(201, 37, 'Leandro Paredes', 'Defensive Midfielder', 5),
(202, 37, 'Enzo Fernandez', 'Central Midfielder', 24),
(203, 37, 'Alexis Mac Allister', 'Central Midfielder', 20),
(204, 37, 'Exequiel Palacios', 'Central Midfielder', 14),
(205, 37, 'Lionel Messi', 'Right Winger', 10),
(206, 37, 'Angel Di Maria', 'Right Winger', 11),
(207, 37, 'Nicolas Gonzalez', 'Left Winger', 15),
(208, 37, 'Paulo Dybala', 'Forward', 21),
(209, 37, 'Julian Alvarez', 'Centre Forward', 9),
(210, 37, 'Lautaro Martinez', 'Centre Forward', 22),
(211, 37, 'Angel Correa', 'Forward', 16),

--uruguay
(212, 38, 'Sergio Rochet', 'Goalkeeper', 1),
(213, 38, 'Fernando Muslera', 'Goalkeeper', 23),
(214, 38, 'Sebastian Sosa', 'Goalkeeper', 12),
(215, 38, 'Jose Maria Gimenez', 'Centre Back', 2),
(216, 38, 'Ronald Araujo', 'Centre Back', 4),
(217, 38, 'Sebastian Coates', 'Centre Back', 19),
(218, 38, 'Matias Vina', 'Left Back', 17),
(219, 38, 'Guillermo Varela', 'Right Back', 13),
(220, 38, 'Federico Valverde', 'Central Midfielder', 15),
(221, 38, 'Rodrigo Bentancur', 'Central Midfielder', 6),
(222, 38, 'Manuel Ugarte', 'Defensive Midfielder', 5),
(223, 38, 'Nicolas De La Cruz', 'Attacking Midfielder', 7),
(224, 38, 'Facundo Pellistri', 'Right Winger', 10),
(225, 38, 'Maximiliano Araujo', 'Left Winger', 20),
(226, 38, 'Darwin Nunez', 'Centre Forward', 9),
(227, 38, 'Luis Suarez', 'Centre Forward', 21),

--Colombia Team
(228, 39, 'Camilo Vargas', 'Goalkeeper', 1),
(229, 39, 'David Ospina', 'Goalkeeper', 23),
(230, 39, 'Alvaro Montero', 'Goalkeeper', 12),
(231, 39, 'Yerry Mina', 'Centre Back', 13),
(232, 39, 'Davinson Sanchez', 'Centre Back', 23),
(233, 39, 'Carlos Cuesta', 'Centre Back', 2),
(234, 39, 'Daniel Munoz', 'Right Back', 21),
(235, 39, 'Johan Mojica', 'Left Back', 17),
(236, 39, 'Wilmar Barrios', 'Defensive Midfielder', 5),
(237, 39, 'Jefferson Lerma', 'Central Midfielder', 16),
(238, 39, 'James Rodriguez', 'Attacking Midfielder', 10),
(239, 39, 'Jorge Carrascal', 'Attacking Midfielder', 8),
(240, 39, 'Luis Diaz', 'Left Winger', 7),
(241, 39, 'Juan Cuadrado', 'Right Winger', 11),
(242, 39, 'Rafael Borre', 'Centre Forward', 19),
(243, 39, 'Miguel Borja', 'Centre Forward', 9),

--Austria Team
(244, 40, 'Alexander Schlager', 'Goalkeeper', 1),
(245, 40, 'Heinz Lindner', 'Goalkeeper', 12),
(246, 40, 'Patrick Pentz', 'Goalkeeper', 23),
(247, 40, 'David Alaba', 'Centre Back', 8),
(248, 40, 'Maximilian Wober', 'Centre Back', 5),
(249, 40, 'Kevin Danso', 'Centre Back', 4),
(250, 40, 'Stefan Posch', 'Right Back', 21),
(251, 40, 'Phillipp Mwene', 'Left Back', 16),
(252, 40, 'Konrad Laimer', 'Central Midfielder', 20),
(253, 40, 'Marcel Sabitzer', 'Central Midfielder', 9),
(254, 40, 'Florian Grillitsch', 'Defensive Midfielder', 10),
(255, 40, 'Christoph Baumgartner', 'Attacking Midfielder', 19),
(256, 40, 'Michael Gregoritsch', 'Forward', 11),
(257, 40, 'Marko Arnautovic', 'Centre Forward', 7),

--Jordan Team
(258, 41, 'Yazeed Abu Laila', 'Goalkeeper', 1),
(259, 41, 'Abdullah Al-Fakhouri', 'Goalkeeper', 12),
(260, 41, 'Yazan Al-Arab', 'Centre Back', 5),
(261, 41, 'Abdallah Nasib', 'Centre Back', 3),
(262, 41, 'Baha Faisal', 'Right Back', 2),
(263, 41, 'Nizar Al-Rashdan', 'Defensive Midfielder', 8),
(264, 41, 'Noor Al-Rawabdeh', 'Central Midfielder', 21),
(265, 41, 'Musa Al-Taamari', 'Right Winger', 10),
(266, 41, 'Mahmoud Al-Mardi', 'Left Winger', 13),
(267, 41, 'Yazan Al-Naimat', 'Centre Forward', 9),

--Panama Team
(268, 42, 'Orlando Mosquera', 'Goalkeeper', 1),
(269, 42, 'Luis Mejia', 'Goalkeeper', 12),
(270, 42, 'Fidel Escobar', 'Centre Back', 2),
(271, 42, 'Andres Andrade', 'Centre Back', 16),
(272, 42, 'Harold Cummings', 'Centre Back', 3),
(273, 42, 'Eric Davis', 'Left Back', 15),
(274, 42, 'Anibal Godoy', 'Defensive Midfielder', 20),
(275, 42, 'Adalberto Carrasquilla', 'Central Midfielder', 8),
(276, 42, 'Ismael Diaz', 'Left Winger', 11),
(277, 42, 'Yoel Barcenas', 'Right Winger', 10),
(278, 42, 'Jose Fajardo', 'Centre Forward', 9),
(279, 42, 'Cecilio Waterman', 'Centre Forward', 18),

--United States Team 
(280, 4, 'Matt Turner', 'Goalkeeper', 1),
(281, 4, 'Ethan Horvath', 'Goalkeeper', 18),
(282, 4, 'Sean Johnson', 'Goalkeeper', 25),
(283, 4, 'Walker Zimmerman', 'Centre Back', 3),
(284, 4, 'Chris Richards', 'Centre Back', 2),
(285, 4, 'Tim Ream', 'Centre Back', 13),
(286, 4, 'Sergino Dest', 'Right Back', 8),
(287, 4, 'DeAndre Yedlin', 'Right Back', 22),
(288, 4, 'Antonee Robinson', 'Left Back', 5),
(289, 4, 'Tyler Adams', 'Defensive Midfielder', 4),
(290, 4, 'Weston McKennie', 'Central Midfielder', 6),
(291, 4, 'Yunus Musah', 'Central Midfielder', 10),
(292, 4, 'Giovanni Reyna', 'Attacking Midfielder', 7),
(293, 4, 'Christian Pulisic', 'Left Winger', 11),
(294, 4, 'Timothy Weah', 'Right Winger', 21),
(295, 4, 'Folarin Balogun', 'Centre Forward', 9),
(296, 4, 'Ricardo Pepi', 'Centre Forward', 16),

--Canada Team
(297, 5, 'Milan Borjan', 'Goalkeeper', 1),
(298, 5, 'Dayne St Clair', 'Goalkeeper', 16),
(299, 5, 'Steven Vitoria', 'Centre Back', 5),
(300, 5, 'Kamal Miller', 'Centre Back', 4),
(301, 5, 'Alistair Johnston', 'Right Back', 2),
(302, 5, 'Richie Laryea', 'Right Back', 22),
(303, 5, 'Sam Adekugbe', 'Left Back', 19),
(304, 5, 'Stephen Eustaquio', 'Central Midfielder', 7),
(305, 5, 'Atiba Hutchinson', 'Central Midfielder', 13),
(306, 5, 'Jonathan David', 'Centre Forward', 20),
(307, 5, 'Cyle Larin', 'Centre Forward', 17),
(308, 5, 'Alphonso Davies', 'Left Winger', 10),
--Mexico Team 
(309, 6, 'Guillermo Ochoa', 'Goalkeeper', 13),
(310, 6, 'Carlos Acevedo', 'Goalkeeper', 1),
(311, 6, 'Cesar Montes', 'Centre Back', 3),
(312, 6, 'Johan Vasquez', 'Centre Back', 5),
(313, 6, 'Jorge Sanchez', 'Right Back', 2),
(314, 6, 'Jesus Gallardo', 'Left Back', 23),
(315, 6, 'Edson Alvarez', 'Defensive Midfielder', 4),
(316, 6, 'Luis Chavez', 'Central Midfielder', 24),
(317, 6, 'Orbelin Pineda', 'Attacking Midfielder', 17),
(318, 6, 'Hirving Lozano', 'Left Winger', 22),
(319, 6, 'Uriel Antuna', 'Right Winger', 15),
(320, 6, 'Raul Jimenez', 'Centre Forward', 9),
(321, 6, 'Santiago Gimenez', 'Centre Forward', 11),

--Senegal Team
(322, 7, 'Edouard Mendy', 'Goalkeeper', 16),
(323, 7, 'Alfred Gomis', 'Goalkeeper', 1),
(324, 7, 'Kalidou Koulibaly', 'Centre Back', 3),
(325, 7, 'Abdou Diallo', 'Centre Back', 22),
(326, 7, 'Pape Abou Cisse', 'Centre Back', 4),
(327, 7, 'Youssouf Sabaly', 'Right Back', 12),
(328, 7, 'Ismail Jakobs', 'Left Back', 14),
(329, 7, 'Idrissa Gueye', 'Defensive Midfielder', 5),
(330, 7, 'Nampalys Mendy', 'Central Midfielder', 6),
(331, 7, 'Pape Gueye', 'Central Midfielder', 26),
(332, 7, 'Sadio Mane', 'Left Winger', 10),
(333, 7, 'Ismaila Sarr', 'Right Winger', 18),
(334, 7, 'Boulaye Dia', 'Centre Forward', 9),
(335, 7, 'Nicolas Jackson', 'Centre Forward', 7),

--Haiti Team
(336, 9, 'Josue Duverger', 'Goalkeeper', 1),
(337, 9, 'Alexandre Pierre', 'Goalkeeper', 12),
(338, 9, 'Ricardo Ade', 'Centre Back', 4),
(339, 9, 'Carlens Arcus', 'Right Back', 2),
(340, 9, 'Alex Christian Jr', 'Left Back', 3),
(341, 9, 'Derrick Etienne Jr', 'Midfielder', 10),
(342, 9, 'Bryan Alceus', 'Central Midfielder', 8),
(343, 9, 'Duckens Nazon', 'Centre Forward', 9),
(344, 9, 'Frantzdy Pierrot', 'Centre Forward', 20),
(345, 9, 'Carnejy Antoine', 'Forward', 11),

--Algeria Team
(346, 10, 'Anthony Mandrea', 'Goalkeeper', 1),
(347, 10, 'Alexis Guendouz', 'Goalkeeper', 16),
(348, 10, 'Aissa Mandi', 'Centre Back', 2),
(349, 10, 'Ramy Bensebaini', 'Left Back', 3),
(350, 10, 'Youcef Atal', 'Right Back', 20),
(351, 10, 'Djamel Benlamri', 'Centre Back', 5),
(352, 10, 'Ismael Bennacer', 'Central Midfielder', 8),
(353, 10, 'Houssem Aouar', 'Attacking Midfielder', 10),
(354, 10, 'Sofiane Feghouli', 'Midfielder', 7),
(355, 10, 'Riyad Mahrez', 'Right Winger', 21),
(356, 10, 'Said Benrahma', 'Left Winger', 11),
(357, 10, 'Islam Slimani', 'Centre Forward', 9),
(358, 10, 'Baghdad Bounedjah', 'Centre Forward', 13),
(359, 11, 'Mohamed El Shenawy', 'Goalkeeper', 1),
(360, 11, 'Mohamed Sobhi', 'Goalkeeper', 16),
(361, 11, 'Ahmed Hegazi', 'Centre Back', 6),
(362, 11, 'Mahmoud Hamdi', 'Centre Back', 15),
(363, 11, 'Mohamed Hany', 'Right Back', 3),
(364, 11, 'Ahmed Fattouh', 'Left Back', 13),
(365, 11, 'Tarek Hamed', 'Defensive Midfielder', 8),
(366, 11, 'Mohamed Elneny', 'Central Midfielder', 17),
(367, 11, 'Emam Ashour', 'Central Midfielder', 22),
(368, 11, 'Mohamed Salah', 'Right Winger', 10),
(369, 11, 'Omar Marmoush', 'Left Winger', 7),
(370, 11, 'Mostafa Mohamed', 'Centre Forward', 11),
(371, 11, 'Ahmed Hassan Kouka', 'Centre Forward', 9),

--Ghana Team
(372, 13, 'Lawrence Ati-Zigi', 'Goalkeeper', 1),
(373, 13, 'Joe Wollacott', 'Goalkeeper', 12),
(374, 13, 'Mohammed Salisu', 'Centre Back', 4),
(375, 13, 'Daniel Amartey', 'Centre Back', 18),
(376, 13, 'Tariq Lamptey', 'Right Back', 2),
(377, 13, 'Thomas Partey', 'Midfielder', 5),
(378, 13, 'Mohammed Kudus', 'Attacking Midfielder', 20),
(379, 13, 'Andre Ayew', 'Left Winger', 10),
(380, 13, 'Jordan Ayew', 'Forward', 9),
(381, 13, 'Inaki Williams', 'Centre Forward', 19),

--Scotland Team
(382, 14, 'Angus Gunn', 'Goalkeeper', 1),
(383, 14, 'Andrew Robertson', 'Left Back', 3),
(384, 14, 'Kieran Tierney', 'Centre Back', 6),
(385, 14, 'Jack Hendry', 'Centre Back', 13),
(386, 14, 'Scott McTominay', 'Central Midfielder', 4),
(387, 14, 'Billy Gilmour', 'Central Midfielder', 14),
(388, 14, 'John McGinn', 'Attacking Midfielder', 7),
(389, 14, 'Ryan Christie', 'Right Winger', 11),
(390, 14, 'Che Adams', 'Centre Forward', 10),
(391, 14, 'Lyndon Dykes', 'Centre Forward', 9),

--Japan Team 
(392, 15, 'Zion Suzuki', 'Goalkeeper', 23),
(393, 15, 'Takehiro Tomiyasu', 'Centre Back', 22),
(394, 15, 'Ko Itakura', 'Centre Back', 4),
(395, 15, 'Wataru Endo', 'Defensive Midfielder', 6),
(396, 15, 'Hidemasa Morita', 'Central Midfielder', 5),
(397, 15, 'Takefusa Kubo', 'Right Winger', 20),
(398, 15, 'Kaoru Mitoma', 'Left Winger', 7),
(399, 15, 'Takumi Minamino', 'Attacking Midfielder', 8),
(400, 15, 'Ayase Ueda', 'Centre Forward', 9),
(401, 15, 'Kyogo Furuhashi', 'Centre Forward', 11),

--Korea Republic
(402, 16, 'Jo Hyeon-woo', 'Goalkeeper', 21),
(403, 16, 'Kim Min-jae', 'Centre Back', 4),
(404, 16, 'Kim Young-gwon', 'Centre Back', 19),
(405, 16, 'Seol Young-woo', 'Right Back', 22),
(406, 16, 'Hwang In-beom', 'Central Midfielder', 6),
(407, 16, 'Lee Kang-in', 'Right Winger', 18),
(408, 16, 'Son Heung-min', 'Left Winger', 7),
(409, 16, 'Lee Jae-sung', 'Attacking Midfielder', 10),
(410, 16, 'Hwang Hee-chan', 'Forward', 11),
(411, 16, 'Cho Gue-sung', 'Centre Forward', 9),

--Paraguay Team
(412, 17, 'Carlos Coronel', 'Goalkeeper', 1),
(413, 17, 'Gustavo Gomez', 'Centre Back', 15),
(414, 17, 'Omar Alderete', 'Centre Back', 3),
(415, 17, 'Mathias Villasanti', 'Midfielder', 23),
(416, 17, 'Miguel Almiron', 'Right Winger', 10),
(417, 17, 'Julio Enciso', 'Attacking Midfielder', 19),
(418, 17, 'Antonio Sanabria', 'Centre Forward', 9),

--Saudi Arabia
(419, 18, 'Mohammed Al-Owais', 'Goalkeeper', 21),
(420, 18, 'Ali Al-Bulaihi', 'Centre Back', 5),
(421, 18, 'Saud Abdulhamid', 'Right Back', 12),
(422, 18, 'Mohamed Kanno', 'Central Midfielder', 23),
(423, 18, 'Salem Al-Dawsari', 'Left Winger', 10),
(424, 18, 'Firas Al-Buraikan', 'Centre Forward', 9),
(425, 18, 'Saleh Al-Shehri', 'Centre Forward', 11),

--Croata Team
(426, 20, 'Dominik Livakovic', 'Goalkeeper', 1),
(427, 20, 'Josko Gvardiol', 'Centre Back', 4),
(428, 20, 'Josip Sutalo', 'Centre Back', 6),
(429, 20, 'Josip Stanisic', 'Right Back', 2),
(430, 20, 'Luka Modric', 'Central Midfielder', 10),
(431, 20, 'Mateo Kovacic', 'Central Midfielder', 8),
(432, 20, 'Marcelo Brozovic', 'Defensive Midfielder', 11),
(433, 20, 'Ivan Perisic', 'Left Winger', 14),
(434, 20, 'Andrej Kramaric', 'Centre Forward', 9),
(435, 20, 'Bruno Petkovic', 'Centre Forward', 17),

--Austrailia Team
(436, 21, 'Mathew Ryan', 'Goalkeeper', 1),
(437, 21, 'Harry Souttar', 'Centre Back', 19),
(438, 21, 'Kye Rowles', 'Centre Back', 4),
(439, 21, 'Aziz Behich', 'Left Back', 16),
(440, 21, 'Jackson Irvine', 'Central Midfielder', 22),
(441, 21, 'Keanu Baccus', 'Midfielder', 20),
(442, 21, 'Riley McGree', 'Attacking Midfielder', 14),
(443, 21, 'Craig Goodwin', 'Left Winger', 23),
(444, 21, 'Mitchell Duke', 'Centre Forward', 15),
(445, 21, 'Kusini Yengi', 'Centre Forward', 11),

--Qarta
(446, 22, 'Meshaal Barsham', 'Goalkeeper', 22),
(447, 22, 'Lucas Mendes', 'Centre Back', 12),
(448, 22, 'Al-Mahdi Ali Mukhtar', 'Centre Back', 3),
(449, 22, 'Pedro Miguel', 'Right Back', 2),
(450, 22, 'Hassan Al-Haydos', 'Attacking Midfielder', 10),
(451, 22, 'Ahmed Fatehi', 'Midfielder', 20),
(452, 22, 'Jassem Gaber', 'Midfielder', 24),
(453, 22, 'Akram Afif', 'Left Winger', 11),
(454, 22, 'Almoez Ali', 'Centre Forward', 19),

--Tunasia Team
(455, 23, 'Aymen Dahmen', 'Goalkeeper', 16),
(456, 23, 'Montassar Talbi', 'Centre Back', 4),
(457, 23, 'Yassine Meriah', 'Centre Back', 2),
(458, 23, 'Ali Maaloul', 'Left Back', 12),
(459, 23, 'Aissa Laidouni', 'Central Midfielder', 14),
(460, 23, 'Ellyes Skhiri', 'Defensive Midfielder', 17),
(461, 23, 'Hamza Rafia', 'Attacking Midfielder', 10),
(462, 23, 'Youssef Msakni', 'Left Winger', 7),
(463, 23, 'Elias Achouri', 'Right Winger', 11),

--Uzbekhistan Team 
(464, 24, 'Utkir Yusupov', 'Goalkeeper', 1),
(465, 24, 'Abdukodir Khusanov', 'Centre Back', 15),
(466, 24, 'Rustam Ashurmatov', 'Centre Back', 5),
(467, 24, 'Sherzod Nasrullaev', 'Left Back', 4),
(468, 24, 'Odiljon Hamrobekov', 'Midfielder', 9),
(469, 24, 'Otabek Shukurov', 'Central Midfielder', 7),
(470, 24, 'Abbosbek Fayzullaev', 'Attacking Midfielder', 22),
(471, 24, 'Jaloliddin Masharipov', 'Left Winger', 10),
(472, 24, 'Eldor Shomurodov', 'Centre Forward', 14),
(473, 27, 'Diogo Costa', 'Goalkeeper', 22),
(474, 27, 'Ruben Dias', 'Centre Back', 4),
(475, 27, 'Joao Cancelo', 'Full Back', 2),
(476, 27, 'Bruno Fernandes', 'Attacking Midfielder', 8),
(477, 27, 'Bernardo Silva', 'Right Winger', 10),
(478, 27, 'Cristiano Ronaldo', 'Centre Forward', 7),
(479, 28, 'Bart Verbruggen', 'Goalkeeper', 1),
(480, 28, 'Virgil van Dijk', 'Centre Back', 4),
(481, 28, 'Nathan Ake', 'Left Back', 5),
(482, 28, 'Frenkie de Jong', 'Central Midfielder', 21),
(483, 28, 'Xavi Simons', 'Attacking Midfielder', 7),
(484, 28, 'Cody Gakpo', 'Left Winger', 11),

--Belgium Team
(485, 29, 'Koen Casteels', 'Goalkeeper', 1),
(486, 29, 'Jan Vertonghen', 'Centre Back', 5),
(487, 29, 'Wout Faes', 'Centre Back', 4),
(488, 29, 'Kevin De Bruyne', 'Attacking Midfielder', 7),
(489, 29, 'Jeremy Doku', 'Left Winger', 11),
(490, 29, 'Romelu Lukaku', 'Centre Forward', 10),
(491, 30, 'Vozinha', 'Goalkeeper', 1),
(492, 30, 'Logan Costa', 'Centre Back', 4),
(493, 30, 'Ryan Mendes', 'Right Winger', 20),
(494, 30, 'Bebe', 'Forward', 10),
(495, 30, 'Garry Rodrigues', 'Left Winger', 7),
(496, 31, 'Orjan Nyland', 'Goalkeeper', 1),
(497, 31, 'Leo Ostigard', 'Centre Back', 4),
(498, 31, 'Martin Odegaard', 'Attacking Midfielder', 10),
(499, 31, 'Erling Haaland', 'Centre Forward', 9),
(500, 31, 'Alexander Sorloth', 'Centre Forward', 7),

--SwitzerLand
(501, 32, 'Yann Sommer', 'Goalkeeper', 1),
(502, 32, 'Manuel Akanji', 'Centre Back', 5),
(503, 32, 'Granit Xhaka', 'Central Midfielder', 10),
(504, 32, 'Xherdan Shaqiri', 'Right Winger', 23),
(505, 32, 'Breel Embolo', 'Centre Forward', 7),
(506, 33, 'Alexander Dominguez', 'Goalkeeper', 22),
(507, 33, 'Piero Hincapie', 'Centre Back', 3),
(508, 33, 'Moises Caicedo', 'Defensive Midfielder', 23),
(509, 33, 'Kendry Paez', 'Attacking Midfielder', 10),
(510, 33, 'Enner Valencia', 'Centre Forward', 13),

--Cote Divoire
(511, 34, 'Yahia Fofana', 'Goalkeeper', 1),
(512, 34, 'Evan Ndicka', 'Centre Back', 21),
(513, 34, 'Franck Kessie', 'Central Midfielder', 8),
(514, 34, 'Simon Adingra', 'Left Winger', 24),
(515, 34, 'Sebastien Haller', 'Centre Forward', 22),
(516, 35, 'Eloy Room', 'Goalkeeper', 1),
(517, 35, 'Cuco Martina', 'Right Back', 2),
(518, 35, 'Leandro Bacuna', 'Central Midfielder', 7),
(519, 35, 'Juninho Bacuna', 'Midfielder', 10),
(520, 35, 'Rangelo Janga', 'Centre Forward', 9),

--New Zealand Team 
(521, 36, 'Oliver Sail', 'Goalkeeper', 1),
(522, 36, 'Michael Boxall', 'Centre Back', 4),
(523, 36, 'Liborato Cacace', 'Left Back', 13),
(524, 36, 'Sarpreet Singh', 'Attacking Midfielder', 10),
(525, 36, 'Chris Wood', 'Centre Forward', 9);


SELECT * FROM [dbo].[Player]

ALTER TABLE [dbo].[Player]
ALTER COLUMN PlayerName VARCHAR(50);

ALTER TABLE [dbo].[Matches]
ALTER COLUMN StadiumID INT NOT NULL;
ALTER TABLE [dbo].[Matches]
ALTER COLUMN HomeTeamID INT NOT NULL;
ALTER TABLE [dbo].[Matches]
ALTER COLUMN AwayTeamID INT NOT NULL;
ALTER TABLE [dbo].[Matches]
ALTER COLUMN AwayTeamID INT NOT NULL;
ALTER TABLE [dbo].[Matches]
ALTER COLUMN MatchDate DATETIME NOT NULL;
ALTER TABLE [dbo].[Matches]
ALTER COLUMN Stage VARCHAR(50) NOT NULL;

INSERT INTO [dbo].[Coach] VALUES
(1, 1, 'Dorival Júnior'),        -- Brazil
(2, 2, 'Julian Nagelsmann'),      -- Germany
(3, 3, 'Hugo Broos'),             -- South Africa
(4, 4, 'Mauricio Pochettino'),    -- United States
(5, 5, 'Jesse Marsch'),           -- Canada
(6, 6, 'Javier Aguirre'),         -- Mexico
(7, 7, 'Aliou Cissé'),            -- Senegal
(8, 8, 'Walid Regragui'),         -- Morocco
(9, 9, 'Sébastien Migné'),        -- Haiti
(10, 10, 'Vladimir Petković'),    -- Algeria
(11, 11, 'Hossam Hassan'),        -- Egypt
(12, 12, 'Amir Ghalenoei'),       -- Iran
(13, 13, 'Otto Addo'),            -- Ghana
(14, 14, 'Steve Clarke'),         -- Scotland
(15, 15, 'Hajime Moriyasu'),      -- Japan
(16, 16, 'Hong Myung-bo'),        -- Korea Republic
(17, 17, 'Gustavo Alfaro'),       -- Paraguay
(18, 18, 'Roberto Mancini'),      -- Saudi Arabia
(19, 19, 'Didier Deschamps'),     -- France
(20, 20, 'Zlatko Dalić'),         -- Croatia
(21, 21, 'Tony Popovic'),         -- Australia
(22, 22, 'Tintín Márquez'),       -- Qatar
(23, 23, 'Faouzi Benzarti'),      -- Tunisia
(24, 24, 'Srečko Katanec'),       -- Uzbekistan
(25, 25, 'Luis de la Fuente'),    -- Spain
(26, 26, 'Thomas Tuchel'),        -- England
(27, 27, 'Roberto Martínez'),     -- Portugal
(28, 28, 'Ronald Koeman'),        -- Netherlands
(29, 29, 'Domenico Tedesco'),     -- Belgium
(30, 30, 'Bubista'),              -- Cabo Verde
(31, 31, 'Ståle Solbakken'),      -- Norway
(32, 32, 'Murat Yakin'),          -- Switzerland
(33, 33, 'Sebastián Beccacece'),  -- Ecuador
(34, 34, 'Emerse Faé'),           -- Cote Divoire
(35, 35, 'Dick Advocaat'),        -- Curacao
(36, 36, 'Darren Bazeley'),       -- New Zealand
(37, 37, 'Lionel Scaloni'),       -- Argentina
(38, 38, 'Marcelo Bielsa'),       -- Uruguay
(39, 39, 'Néstor Lorenzo'),       -- Colombia
(40, 40, 'Ralf Rangnick'),        -- Austria
(41, 41, 'Jamal Sellami'),        -- Jordan
(42, 42, 'Thomas Christiansen');  --Panama

INSERT INTO [dbo].[Matches] VALUES
-- Match 1: The Opening Game in Toronto
(1, 1, 5, 1, 1, 2, '2026-06-11 18:00:00', 'Group Stage'), -- Canada vs Brazil

-- Match 2: Big clash in Mexico City
(2, 4, 6, 2, 2, 2, '2026-06-12 20:00:00', 'Group Stage'), -- Mexico vs Germany

-- Match 3: African Derby in Miami
(3, 12, 8, 11, 1, 0, '2026-06-13 15:00:00', 'Group Stage'), -- Morocco vs Egypt

-- Match 4: Haiti vs France in New York
(4, 13, 9, 19, 1, 3, '2026-06-14 19:00:00', 'Group Stage'), -- Haiti vs France

-- Match 5: Argentina vs Portugal in Los Angeles
(5, 11, 37, 27, 2, 1, '2026-06-15 21:00:00', 'Group Stage'), -- Argentina vs Portugal

-- Match 6: Asian Powerhouse clash in Seattle
(6, 3, 15, 16, 0, 0, '2026-06-16 17:00:00', 'Group Stage'), -- Japan vs Korea Republic

-- Match 7: England vs Scotland in Boston
(7, 7, 26, 14, 2, 0, '2026-06-17 14:00:00', 'Group Stage'), -- England vs Scotland

-- Match 8: Norway vs Netherlands in Dallas
(8, 8, 31, 28, 1, 2, '2026-06-18 13:00:00', 'Group Stage'), -- Norway vs Netherlands

-- Match 9: Australia vs USA in San Francisco
(9, 15, 21, 4, 1, 1, '2026-06-19 18:30:00', 'Group Stage'), -- Australia vs USA

-- Match 10: Final Group game in Philadelphia
(10, 14, 34, 42, 2, 0, '2026-06-20 16:00:00', 'Group Stage'), -- Cote Divoire vs Panama


-- Match 11: South Africa vs Senegal Game (Added to your list)
(11, 8, 3, 7, 1, 1, '2026-06-21 20:00:00', 'Group Stage'),

-- Match 12: France vs Croatia (Referenced by Tickets 10 & 11)
-- Using Stadium 13 (New York/New Jersey)
(12, 13, 19, 20, 2, 1, '2026-06-22 20:00:00', 'Group Stage'),

-- Match 13: Spain vs England (Referenced by Tickets 12 & 13)
-- Using Stadium 11 (Los Angeles)
(13, 11, 25, 26, 1, 0, '2026-06-23 18:00:00', 'Group Stage'),

-- Match 14: Additional Match (e.g., Portugal vs Netherlands)
-- Using Stadium 8 (Dallas)
(14, 16, 27, 28, 2, 2, '2026-06-24 15:00:00', 'Group Stage'),

-- Match 15: Additional Match (e.g., Argentina vs Uruguay)
-- Using Stadium 15 (San Francisco)
(15, 15, 37, 38, 1, 0, '2026-06-25 19:00:00', 'Group Stage'),

-- Match 16: Senegal vs Morocco (Referenced by Ticket 18)
(16, 9, 7, 8, 1, 1, '2026-06-26 19:00:00', 'Group Stage'),

-- Match 17: Egypt vs Cote Divoire (Referenced by Ticket 20)
(17, 6, 11, 34, 2, 1, '2026-06-27 17:00:00', 'Group Stage');
GO


INSERT INTO [dbo].[Ticket] VALUES
-- Tickets for Match 1 (Canada vs Brazil)
(1, 1, 'A101', 150.00),
(2, 1, 'A102', 150.00),
(3, 1, 'B205', 75.00),

-- Tickets for Match 5 (Argentina vs Portugal - High Demand!)
(4, 5, 'VIP-1', 500.00),
(5, 5, 'VIP-2', 500.00),
(6, 5, 'C310', 120.00),

-- Tickets for Match 11 (South Africa vs Senegal)
(7, 11, 'S01', 95.00),
(8, 11, 'S02', 95.00),
(9, 11, 'G55', 45.00),

-- Tickets for Match 19 (France vs Croatia)
(10, 12, 'CAT1-10', 200.00),
(11, 12, 'CAT1-11', 200.00),

-- Tickets for Match 20 (Spain vs England)
(12, 13, 'E15', 180.00),
(13, 13, 'E16', 180.00),

-- Tickets for Various other matches
(14, 2, 'MX-01', 110.00),  -- Mexico vs Germany
(15, 3, 'MIA-99', 85.00),   -- Morocco vs Egypt
(16, 4, 'NY-22', 130.00),   -- Haiti vs France
(17, 8, 'DAL-12', 90.00),   -- Norway vs Netherlands
(18, 16, 'MAR-01', 110.00), -- Senegal vs Morocco
(19, 15, 'ARG-44', 160.00), -- Argentina vs Uruguay
(20, 17, 'EGY-09', 70.00);  -- Egypt vs Cote Divoire

INSERT INTO Fan (FanID, FanName, Email) VALUES
(1, 'Thabo Mokoena', 'thabo.m@gmail.com'),      -- South Africa Fan
(2, 'Lucas Silva', 'lucas.silva@uol.com.br'),   -- Brazil Fan
(3, 'Amelie Dubois', 'a.dubois@yahoo.fr'),      -- France Fan
(4, 'John Smith', 'jsmith@outlook.com'),        -- USA Fan
(5, 'Fatima Al-Sayed', 'fatima.s@aucegypt.edu'), -- Egypt Fan
(6, 'Diego Rodriguez', 'diego.r@gmail.com'),     -- Argentina Fan
(7, 'Lerato Dlamini', 'lerato.d@sabc.co.za'),   -- South Africa Fan
(8, 'Yuki Tanaka', 'y.tanaka@sony.jp'),         -- Japan Fan
(9, 'Kwame Mensah', 'k.mensah@ghana.com'),      -- Ghana Fan
(10, 'Sonia Fernandez', 'sonia.f@terra.es');    -- Spain Fan
GO

INSERT INTO Booking (BookingID, TicketID, FanID, BookingDate) VALUES
-- Thabo (Fan 1) buys a seat for South Africa (Match 11)
(1, 7, 1, '2026-04-01 10:00:00'), 

-- Lucas (Fan 2) buys a seat for Brazil (Match 1)
(2, 1, 2, '2026-04-02 11:30:00'),

-- Amelie (Fan 3) buys a seat for France (Match 4)
(3, 16, 3, '2026-04-02 14:45:00'),

-- John (Fan 4) buys a seat for USA (Match 9)
(4, 15, 4, '2026-04-03 09:15:00'),

-- Fatima (Fan 5) buys a seat for Egypt (Match 3)
(5, 12, 5, '2026-04-04 16:20:00'),

-- Diego (Fan 6) buys a seat for Argentina (Match 5)
(6, 4, 6, '2026-04-05 12:00:00'),

-- Lerato (Fan 7) buys another seat for South Africa (Match 11)
(7, 8, 7, '2026-04-05 13:10:00'),

-- Yuki (Fan 8) buys a seat for Japan (Match 6)
(8, 14, 8, '2026-04-06 10:05:00'),

-- Kwame (Fan 9) buys a seat for Ghana (Match 8)
(9, 17, 9, '2026-04-07 15:30:00'),

-- Sonia (Fan 10) buys a seat for Spain (Match 13)
(10, 13, 10, '2026-04-08 11:50:00');
GO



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