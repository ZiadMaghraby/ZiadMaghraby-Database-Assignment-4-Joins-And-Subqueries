-- Task 01
SELECT 
	c.Code as CourseCode,
	UPPER(c.Title) as CourseName,
	d.Name as DepartmentName,
	CAST(c.CreditHours AS tinyint) as CreditHours,
	c.Price as CoursePrice
FROM [academic].[Courses] AS c 
INNER JOIN [academic].[Departments] AS d 
	ON d.Id = c.DepartmentId
WHERE c.IsActive <> 0
ORDER BY c.Price Desc , c.Code ASC


-- Task 02
SELECT 
	d.Code as DeptCode,
	d.Name as Department,
	c.Code as CourseCode,
	ISNULL(c.Title, 'No Courses Available') as Course
FROM [academic].[Departments] as d
Left JOIN [academic].[Courses] as c
on d.Id = c.DepartmentId
WHERE d.IsDeleted <> 1
ORDER BY d.Name ASC , c.Title


-- Task 03
SELECT 
	sp.StudentNumber AS StudentNo,
	CONCAT(u.FirstName , ' ' , u.LastName) as FullName,
	u.Email,
	ISNULL(u.PhoneNumber, 'Not Provided') as Phone,
	sp.AdmissionDate as Admitted ,
	DATEDIFF(DAY, SP.AdmissionDate, SYSUTCDATETIME()) as DaysSinceAdmission,
	SP.CurrentGpa as GPA
	
FROM [identity].[Users] AS u
INNER JOIN [identity].[StudentProfiles] AS sp 
on sp.UserId = u.id
WHERE u.IsDeleted <> 1
ORDER BY sp.AdmissionDate DESC , sp.StudentNumber ASC


-- Task 04
SELECT
	c.Code,
	c.Title as Course,
	CAST(c.CreditHours as tinyint) as CreditHours,
	c.Price
FROM [academic].[Courses] AS c
LEFT JOIN [content].[CourseModules] AS cm
	ON cm.CourseId = c.id
WHERE cm.Id is null and c.IsActive = 1
ORDER BY c.CreditHours DESC, c.Title ASC


-- Task 05
SELECT 
	sp.StudentNumber as StudentNo,
	i.InvoiceNumber as Invoice,
	i.TotalAmount as Total,
	i.PaidAmount as Paid,
	(i.TotalAmount - i.PaidAmount) as Remaining,
	FORMAT(i.DueAtUtc, 'yyyy-MM-dd HH:mm') as DueAtUtc,
	DATEDIFF(DAY,SYSUTCDATETIME(),I.DueAtUtc) AS DaysUntilDue

FROM [identity].[StudentProfiles] as sp 
Inner JOIN [finance].[Invoices] AS i
ON i.StudentId = sp.Id
WHERE i.PaidAmount < i.TotalAmount
ORDER BY (i.TotalAmount - i.PaidAmount) DESC, i.InvoiceNumber ASC


-- Task 06
SELECT 
	i.InvoiceNumber as Invoice,
	i.TotalAmount as InvoiceTotal,
	ISNULL(p.Amount,0) as payment,
	FORMAT(p.PaidAtUtc, 'yyyy-MM-dd HH:mm') as PaidAt,
	CASE
		WHEN p.Id IS NULL THEN 'No Qualifying Payment'
		ELSE 'Payment Recorded'
	END AS Status 
FROM [finance].[Invoices] AS i
LEFT JOIN [finance].[Payments] AS p 
ON p.InvoiceId = i.Id 
AND p.Amount >= 500
ORDER BY i.InvoiceNumber ASC , p.PaidAtUtc DESC

-- Task 07
SELECT 
	c.Title as Course,
	CONCAT(c.Code,'-',s.SectionCode) as Section,
	a.Name as Term,
	s.Capacity as Seats,
	DATEDIFF(DAY, a.StartDate, a.EndDate) as TermLength
FROM [academic].[Courses] AS c
JOIN [delivery].[Sections] AS s
ON s.CourseId = c.Id
JOIN delivery.AcademicTerms as a
ON a.Id = s.TermId
where c.IsActive = 1
ORDER BY a.StartDate DESC, Section ASC


-- Task 08
-- I noticed that there is inconsistant data (Final Score 99 and Grade C)
SELECT 
	sp.StudentNumber as StudentNo,
	CONCAT(u.FirstName , ' ' , u.LastName) as FullName,
	s.SectionCode as Section,
	FORMAT(e.EnrolledAtUtc, 'yyyy-MM-dd HH:mm') as EnrolledAtUtc,
	e.FinalScore as FinalScore,
	ISNULL(e.FinalGrade,'Pending') as Grade

FROM [delivery].[Enrollments] AS e 
JOIN [identity].[StudentProfiles] AS SP
ON sp.Id = e.StudentId
JOIN delivery.Sections as s
ON s.Id = e.SectionId
JOIN [identity].[Users] as u
ON u.Id = sp.UserId
ORDER BY FinalScore DESC, StudentNo ASC

-- Task 09
SELECT 
	C.Title as Course,
	cm.Title as Module,
	L.Title as Lesson,
	ISNULL(L.EstimatedMinutes,0) as Minutes,
	CASE
		WHEN cm.Id IS NULL THEN 'Module Missing'
		WHEN L.Id IS NULL THEN 'Lesson Missing'
		WHEN L.IsPublished = 0 THEN 'Draft'
		ELSE 'Ready'
	END as Status
FROM [academic].[Courses] AS c
LEFT JOIN [content].[CourseModules] AS CM
ON CM.CourseId = C.Id
LEFT JOIN [content].[Lessons] AS L
ON L.ModuleId = CM.Id
ORDER BY Course ASC, cm.SortOrder ASC, l.SortOrder ASC


-- Task 10
SELECT 
	IP.EmployeeNumber as EmployeeNo,
	CONCAT(u.FirstName , ' ' , u.LastName) as Instructor,
	IP.AcademicTitle AS Title,
	c.Title as Course,
	s.SectionCode as Section,
	DATEDIFF(MONTH, ip.HireDate,SYSUTCDATETIME()) as MonthsOfService,
	CASE 
		WHEN SI.isPrimary = 1 then 'Lead Instructor'
		ELSE 'Supporting Instructor'
	END AS Responsibility

FROM [identity].[InstructorProfiles] AS IP
JOIN [identity].[Users] AS U 
ON U.ID = IP.UserId
JOIN delivery.SectionInstructors AS SI
ON ip.Id = si.InstructorId
JOIN [delivery].[Sections] AS S
ON SI.SectionId = S.Id	
JOIN [academic].[Courses] AS C
ON C.Id = S.CourseId
order by ip.HireDate ASC , Instructor ASC