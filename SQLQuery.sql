use Student_information
--1.Which gender records the most in overallscore? 
     select top 1  Gender,avg(OverallScore) as avg_overallscore from Students group by Gender order by avg_overallscore DESC

--2.How many students pass in all exams?
     select count (*)  PassedAll from Students  WHERE MathScore >= 50 AND ReadingScore >= 50 AND WritingScore >= 50;

--3.How many parent_educ_counts are in ParentEduc?
    SELECT COUNT(DISTINCT ParentEduc) AS ParentEducCount
    FROM Students;

--4.What is the most educational degree that parents hold for students?
SELECT TOP 1 ParentEduc, COUNT(*) AS CountEduc
FROM Students
GROUP BY ParentEduc
ORDER BY CountEduc DESC;

--5.Does the type of lunch affect students' performance in exams? هاتو اى اكتر نوع وجبة بتوثر ف اداء امتحانات
SELECT TOP 1 LunchType, AVG(OverallScore) AS AvgScore
FROM Students
GROUP BY LunchType
ORDER BY AvgScore DESC;

--6.Which gender records the most in mathscore , readingscores and writingscores ?
SELECT 'Math' AS Subject, Gender, AVG(MathScore) AS AvgScore
FROM Students
GROUP BY Gender
UNION ALL
SELECT 'Reading', Gender, AVG(ReadingScore)
FROM Students
GROUP BY Gender
UNION ALL
SELECT 'Writing', Gender, AVG(WritingScore)
FROM Students
GROUP BY Gender

--7.What is the overall score for male and female students separately? هجيبها mean لكل نوع عشان 
SELECT Gender, AVG(OverallScore) AS AvgOverall
FROM Students
GROUP BY Gender;

--8.How many students pass in mathscore , writingscore and readingscore?
SELECT 
  COUNT(CASE WHEN MathScore >= 50 THEN 1 END) AS PassedMath,
  COUNT(CASE WHEN ReadingScore >= 50 THEN 1 END) AS PassedReading,
  COUNT(CASE WHEN WritingScore >= 50 THEN 1 END) AS PassedWriting
FROM Students;

--9. Average overallscore per GBA grade
SELECT Gpa, AVG(OverallScore) AS AvgOverall
FROM Students
GROUP BY Gpa
ORDER BY Gpa;

--10.How many students failed in two or more subjects?
  SELECT COUNT(*) AS FailedTwoOrMore
FROM Students
WHERE (CASE WHEN MathScore < 50 THEN 1 ELSE 0 END +
       CASE WHEN ReadingScore < 50 THEN 1 ELSE 0 END +
       CASE WHEN WritingScore < 50 THEN 1 ELSE 0 END) >= 2;

--11.Top 5 and Bottom 5 students by overallscore

-- Top 5
SELECT TOP 5 id, Gender, OverallScore
FROM Students
ORDER BY OverallScore DESC;

-- Bottom 5
SELECT TOP 5 id, Gender, OverallScore
FROM Students
ORDER BY OverallScore ASC;

--12.Average overallscore by both gender and lunch type
  SELECT Gender, LunchType, AVG(OverallScore) AS AvgOverall
FROM Students
GROUP BY Gender, LunchType;

--13. Highest overallscore per ParentEduc level
SELECT ParentEduc, MAX(OverallScore) AS MaxOverall
FROM Students
GROUP BY ParentEduc;

--14.Number of students who scored above 90 in all subjects
SELECT COUNT(*) AS Above90_All
FROM Students
WHERE MathScore > 90 AND ReadingScore > 90 AND WritingScore > 90;

--15.Count how many students in each GBA grade
select Gpa,count(*) AS NumStudents from Students group by Gpa order by Gpa 
