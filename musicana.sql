CREATE TABLE Musician (
    Musician_ID INT PRIMARY KEY,
    Name VARCHAR(40),
    Street VARCHAR(50),
    City VARCHAR(30),
    Phone VARCHAR(20)
);

CREATE TABLE Instrument (
    Instrument_Name VARCHAR(50) PRIMARY KEY,
    Musical_Key VARCHAR(15)
);

CREATE TABLE Album (
    Album_ID INT PRIMARY KEY,
    Title VARCHAR(60),
    Copyright_Date DATE,
    Producer_ID INT,
    FOREIGN KEY (Producer_ID) REFERENCES Musician(Musician_ID)
);

CREATE TABLE Song (
    Song_Title VARCHAR(50) PRIMARY KEY,
    Author VARCHAR(40),
    Album_ID INT,
    FOREIGN KEY (Album_ID) REFERENCES Album(Album_ID)
);

CREATE TABLE Musician_Instrument (
    Musician_ID INT,
    Instrument_Name VARCHAR(50),
    PRIMARY KEY (Musician_ID, Instrument_Name),
    FOREIGN KEY (Musician_ID) REFERENCES Musician(Musician_ID),
    FOREIGN KEY (Instrument_Name) REFERENCES Instrument(Instrument_Name)
);

CREATE TABLE Musician_Song (
    Musician_ID INT,
    Song_Title VARCHAR(50),
    PRIMARY KEY (Musician_ID, Song_Title),
    FOREIGN KEY (Musician_ID) REFERENCES Musician(Musician_ID),
    FOREIGN KEY (Song_Title) REFERENCES Song(Song_Title)
);