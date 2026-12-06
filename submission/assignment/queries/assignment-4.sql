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