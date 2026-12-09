-- CLeansed DIM_Customers Table --
SELECT 
     c.CustomerKey AS CustomerKey,
    --,[GeographyKey]
    --,[CustomerAlternateKey]
    --,[Title]
    c.FirstName AS [First Name],
    --,[MiddleName]
    c.LastName AS [LastName],
    c.FirstName + ' ' + LastName AS [Full Name],
    --,[NameStyle]
    --,[BirthDate]
    --,[MaritalStatus]
    --,[Suffix]
    CASE c.Gender WHEN 'M' THEN 'Male' WHEN 'F' THEN 'Female' END AS Gender,
    --,[EmailAddress]
    --,[YearlyIncome]
    --,[TotalChildren]
    --,[NumberChildrenAtHome]
    --,[EnglishEducation]
    --,[SpanishEducation]
    --,[FrenchEducation]
    --,[EnglishOccupation]
    --,[SpanishOccupation]
    --,[FrenchOccupation]
    --,[HouseOwnerFlag]
    --,[NumberCarsOwned]
    --,[AddressLine1]
    --,[AddressLine2]
    --,[Phone]
    c.DateFirstPurchase AS DateFirstPurchase,
    --,[CommuteDistance]
    g.city AS [Customer City]
  FROM [Project7].[dbo].[DimCustomer] AS c
  LEFT JOIN [Project7].[dbo].[DimGeography]AS g -- Joined in customer city from geography table
  ON g.GeographyKey = c.GeographyKey
  ORDER BY CustomerKey ASC -- Ordered table by customer key 
