USE CreatorStudioDB;

-- 1. Populate Content Categories
INSERT INTO ContentCategories (CategoryName, TargetAudience) VALUES
('Cybersecurity Insights', 'IT Professionals & Enthusiasts'),
('Mindful Mornings', 'Health & Wellness Seekers'),
('The Tech Frontier', 'Early Adopters & Developers');

-- 2. Populate Creators
INSERT INTO Creators (FirstName, LastName, Email, JoinDate) VALUES
('Julian', 'Vance', 'julian.v@creatorstudio.local', '2025-01-15'),
('Clara', 'Torres', 'clara.t@creatorstudio.local', '2025-03-22'),
('Elias', 'Hadi', 'elias.h@creatorstudio.local', '2025-06-10');

-- 3. Populate Sponsors
INSERT INTO Sponsors (BrandName, ContactPerson, IndustryType) VALUES
('QuantumVPN', 'Derek Hale', 'Cybersecurity'),
('Zenith Greens', 'Maya Lin', 'Health & Nutrition'),
('CodeAcademy Pro', 'Sam Rivers', 'EdTech');

-- 4. Populate Episodes
INSERT INTO Episodes (Title, ReleaseDate, DurationMinutes, CategoryID, CreatorID) VALUES
('Zero-Day Threats Explained', '2026-06-10', 45, 1, 1),
('Building a Resilient Mindset', '2026-06-12', 30, 2, 2),
('The Future of Quantum Computing', '2026-06-15', 55, 3, 3),
('Social Engineering Tactics', '2026-06-18', 40, 1, 1);

-- 5. Populate AdPlacements (The complex Many-to-Many relationships)
INSERT INTO AdPlacements (EpisodeID, SponsorID, AdCost, AdPosition) VALUES
(1, 1, 1500.00, 'Pre-Roll'),
(1, 3, 800.00, 'Mid-Roll'),
(2, 2, 1200.00, 'Mid-Roll'),
(3, 3, 2000.00, 'Pre-Roll'),
(4, 1, 1600.00, 'Post-Roll');