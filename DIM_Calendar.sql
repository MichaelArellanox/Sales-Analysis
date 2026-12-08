-- Cleansed DIM_DateTable --
SELECT 
	[DateKey],
	[FullDateAlternateKey] AS Date,
	--,[DayNumberOfWeek]
	[EnglishDayNameOfWeek] AS Day,
	--,[SpanishDayNameOfWeek]
	--,[FrenchDayNameOfWeek]
	--,[DayNumberOfMonth]
	--,[DayNumberOfYear]
	[WeekNumberOfYear] AS WeekNum,
	[EnglishMonthName] AS Month, -- Make this column short and change month name to abbreviation
	LEFT([EnglishMonthName],3) AS MonthShort,
	--,[SpanishMonthName]
	--,[FrenchMonthName]
	[MonthNumberOfYear] AS MonthNum,
	[CalendarQuarter] AS Quarter,
	[CalendarYear] AS Year
	--,[CalendarSemester]
	--,[FiscalQuarter]
	--,[FiscalYear]
	--,[FiscalSemester]
  FROM [Project7].[dbo].[DimDate]
  WHERE CalendarYear >= 2024