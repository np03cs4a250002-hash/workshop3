1. CREATE TABLE Course (
    CourseID INT AUTO_INCREMENT PRIMARY KEY,
    CourseName VARCHAR(100) NOT NULL,
    CourseDescription TEXT
);

2. CREATE TABLE Resource (
    ResourceID INT AUTO_INCREMENT PRIMARY KEY,
    ResourceTitle VARCHAR(100) NOT NULL,
    ResourceType VARCHAR(50),
    CourseID INT,
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID)
);

3. CREATE TABLE Module (
    ModuleID INT AUTO_INCREMENT PRIMARY KEY,
    ModuleName VARCHAR(100) NOT NULL,
    CourseID INT,
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID)
);

4. CREATE TABLE Announcement (
    AnnouncementID INT AUTO_INCREMENT PRIMARY KEY,
    AnnouncementTitle VARCHAR(100),
    AnnouncementDate DATE,
    CourseID INT,
    FOREIGN KEY (CourseID) REFERENCES Course(CourseID)
);

5. INSERT INTO Course
(CourseName, CourseDescription)
VALUES
('Web Development Basics', 'Learn HTML, CSS and JavaScript'),
('Database Management', 'Learn SQL and database design'),
('Machine Learning', 'Introduction to machine learning'),
('Python Programming', 'Learn Python programming');

6. INSERT INTO Resource
(ResourceTitle, ResourceType, CourseID)
VALUES
('HTML Introduction', 'Tutorial', 1),
('CSS Fundamentals', 'Video', 1),
('JavaScript Basics', 'PDF', 1),
('SQL Introduction', 'Tutorial', 2),
('Database Design Guide', 'PDF', 2),
('Introduction to Machine Learning', 'Video', 3),
('Python Fundamentals', 'Tutorial', 4);

7. INSERT INTO Module
(ModuleName, CourseID)
VALUES
('HTML Basics', 1),
('CSS Fundamentals', 1),
('JavaScript Basics', 1),
('Introduction to SQL', 2),
('Database Design', 2),
('Introduction to Machine Learning', 3),
('Python Fundamentals', 4);

8. INSERT INTO Announcement
(AnnouncementTitle, AnnouncementDate, CourseID)
VALUES
('New HTML Tutorial Available', '2026-12-15', 1),
('CSS Practice Session', '2026-12-16', 1),
('SQL Workshop Announcement', '2026-12-17', 2),
('Machine Learning Resources Updated', '2026-12-18', 3),
('Python Programming Update', '2026-12-19', 4),
('Welcome to Learn with Fun', '2026-12-20', NULL);

9. SELECT
    Course.CourseName,
    Module.ModuleName
FROM Course
INNER JOIN Module
ON Course.CourseID = Modules.CourseID;

10. SELECT
    Course.CourseName,
    Resource.ResourceTitle,
    Resource.ResourceType
FROM Course
INNER JOIN Resource
ON Course.CourseID = Resource.CourseID;

11. SELECT
    Course.CourseName,
    Announcement.AnnouncementTitle,
    Announcement.AnnouncementDate
FROM Course
INNER JOIN Announcement
ON Course.CourseID = Announcement.CourseID; 

12. SELECT
    Course.CourseName,
    Module.ModuleName
FROM Course
LEFT JOIN Module
ON Course.CourseID = Module.CourseID;

13. SELECT
    Course.CourseName,
    Resource.ResourceTitle
FROM Course
LEFT JOIN Resource
ON Course.CourseID = Resource.CourseID;

14. SELECT
    Course.CourseName,
    Announcement.AnnouncementTitle
FROM Course
LEFT JOIN Announcement
ON Course.CourseID = Announcement.CourseID;

15. CREATE VIEW CourseModule AS
SELECT
    Course.CourseID,
    Course.CourseName,
    Module.ModuleID,
    Module.ModuleName
FROM Course
LEFT JOIN Module
ON Course.CourseID = Module.CourseID;

16. CREATE VIEW CourseResources AS
SELECT
    Course.CourseID,
    Course.CourseName,
    Resource.ResourceID,
    Resource.ResourceTitle,
    Resource.ResourceType
FROM Course
LEFT JOIN Resource
ON Course.CourseID = Resource.CourseID;

17. CREATE VIEW CourseAnnouncement AS
SELECT
    Course.CourseID,
    Course.CourseName,
    Announcement.AnnouncementID,
    Announcement.AnnouncementTitle,
    Announcement.AnnouncementDate
FROM Course
LEFT JOIN Announcement
ON Course.CourseID = Announcement.CourseID;

18. SELECT COUNT(*) AS TotalCourses
FROM Course;

19. SELECT
    Course.CourseName,
    COUNT(Module.ModuleID) AS TotalModules
FROM Course
LEFT JOIN Module
ON Course.CourseID = Module.CourseID
GROUP BY Course.CourseID, Course.CourseName;

20. SELECT
    Course.CourseName,
    COUNT(Resource.ResourceID) AS TotalResource
FROM Course
LEFT JOIN Resource
ON Course.CourseID = Resource.CourseID
GROUP BY Course.CourseID, Course.CourseName;

21. SELECT
    ResourceType,
    COUNT(*) AS TotalResource
FROM Resource
GROUP BY ResourceType;

22. SELECT
    Course.CourseName,
    COUNT(Announcement.AnnouncementID) AS TotalAnnouncement
FROM Course
LEFT JOIN Announcement
ON Course.CourseID = Announcement.CourseID
GROUP BY Course.CourseID, Course.CourseName;

23. SELECT 'Course' AS TableName, COUNT(*) AS TotalRecords
FROM Course

UNION ALL

SELECT 'Module', COUNT(*)
FROM Module

UNION ALL

SELECT 'Resource', COUNT(*)
FROM Resource

UNION ALL

SELECT 'Announcement', COUNT(*)
FROM Announcement;

24. WITH CourseList AS (
    SELECT CourseID, CourseName, CourseDescription
    FROM Course
)
SELECT *
FROM CourseList;

25. WITH ModuleList AS (
    SELECT
        Module.ModuleID,
        Module.ModuleName,
        Course.CourseName
    FROM Module
    LEFT JOIN Course
    ON Module.CourseID = Course.CourseID
)
SELECT *
FROM ModuleList;

26. WITH ResourceList AS (
    SELECT
        Resource.ResourceID,
        Resource.ResourceTitle,
        Resource.ResourceType,
        Course.CourseName
    FROM Resource
    LEFT JOIN Course
    ON Resource.CourseID = Course.CourseID
)
SELECT *
FROM ResourceList;

27. WITH AnnouncementList AS (
    SELECT
        Announcement.AnnouncementID,
        Announcement.AnnouncementTitle,
        Announcement.AnnouncementDate,
        Course.CourseName
    FROM Announcement
    LEFT JOIN Course
    ON Announcement.CourseID = Course.CourseID
)
SELECT *
FROM AnnouncementList;

28. WITH CourseDetails AS (
    SELECT
        Course.CourseID,
        Course.CourseName,
        Module.ModuleName,
        Resource.ResourceTitle,
        Announcement.AnnouncementTitle
    FROM Course
    LEFT JOIN Module
        ON Course.CourseID = Module.CourseID
    LEFT JOIN Resource
        ON Course.CourseID = Resource.CourseID
    LEFT JOIN Announcement
        ON Course.CourseID = Announcement.CourseID
)
SELECT *
FROM CourseDetails;