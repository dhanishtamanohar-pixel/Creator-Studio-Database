-- 1. Create the Database
CREATE DATABASE IF NOT EXISTS CreatorStudioDB;
USE CreatorStudioDB;

-- 2. Create the Categories Table
CREATE TABLE ContentCategories (
    CategoryID INT AUTO_INCREMENT PRIMARY KEY,
    CategoryName VARCHAR(100) NOT NULL UNIQUE,
    TargetAudience VARCHAR(100) NOT NULL
);

-- 3. Create the Creators Table
CREATE TABLE Creators (
    CreatorID INT AUTO_INCREMENT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(150) UNIQUE NOT NULL,
    JoinDate DATE NOT NULL
);

-- 4. Create the Sponsors Table
CREATE TABLE Sponsors (
    SponsorID INT AUTO_INCREMENT PRIMARY KEY,
    BrandName VARCHAR(100) NOT NULL,
    ContactPerson VARCHAR(100) NOT NULL,
    IndustryType VARCHAR(100) NOT NULL
);

-- 5. Create the Episodes Table (Includes Foreign Keys)
CREATE TABLE Episodes (
    EpisodeID INT AUTO_INCREMENT PRIMARY KEY,
    Title VARCHAR(200) NOT NULL,
    ReleaseDate DATE NOT NULL,
    DurationMinutes INT NOT NULL,
    CategoryID INT,
    CreatorID INT,
    FOREIGN KEY (CategoryID) REFERENCES ContentCategories(CategoryID) ON DELETE SET NULL,
    FOREIGN KEY (CreatorID) REFERENCES Creators(CreatorID) ON DELETE CASCADE,
    CONSTRAINT chk_duration CHECK (DurationMinutes > 0)
);

-- 6. Create the AdPlacements Table (Many-to-Many linking table)
CREATE TABLE AdPlacements (
    PlacementID INT AUTO_INCREMENT PRIMARY KEY,
    EpisodeID INT NOT NULL,
    SponsorID INT NOT NULL,
    AdCost DECIMAL(8, 2) NOT NULL,
    AdPosition VARCHAR(20) NOT NULL DEFAULT 'Mid-Roll',
    FOREIGN KEY (EpisodeID) REFERENCES Episodes(EpisodeID) ON DELETE CASCADE,
    FOREIGN KEY (SponsorID) REFERENCES Sponsors(SponsorID) ON DELETE CASCADE,
    CONSTRAINT chk_adcost CHECK (AdCost >= 0.00),
    CONSTRAINT chk_position CHECK (AdPosition IN ('Pre-Roll', 'Mid-Roll', 'Post-Roll'))
);