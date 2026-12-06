-- Task 1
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


-- Task 2
SELECT 
	d.Code as DeptCode,
	d.Name as Departement,
	c.Code as CourseCode,
	ISNULL(c.Title, 'No Courses Available') as Course
FROM [academic].[Departments] as d
Left JOIN [academic].[Courses] as c
on d.Id = c.DepartmentId
WHERE d.IsDeleted <> 1
ORDER BY d.Name ASC , c.Title



SELECT IsDeleted, COUNT(*) FROM academic.Departments GROUP BY IsDeleted;