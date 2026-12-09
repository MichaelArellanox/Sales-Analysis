-- CLeansed DIM_Product Table --
SELECT 
	 p.[ProductKey],
	p.[ProductAlternateKey] AS ProductItemCode,
	--,[ProductSubcategoryKey]
	--,[WeightUnitMeasureCode]
	--,[SizeUnitMeasureCode]
	p.[EnglishProductName] AS [Product Name],
	ps.EnglishProductSubcategoryName AS [Sub Category], -- joined from sub category table
	pc.EnglishProductCategoryName AS [Product Category], -- joined from category table
	--,[SpanishProductName]
	--,[FrenchProductName]
	--,[StandardCost]
	--,[FinishedGoodsFlag]
	p.[Color] AS [Product Color],
	--,[SafetyStockLevel]
	--,[ReorderPoint]
	--,[ListPrice]
	p.[Size] AS [Product Size],
	--,[SizeRange]
	--,[Weight]
	--,[DaysToManufacture]
	p.[ProductLine] AS [Product Line],
	--,[DealerPrice]
	--,[Class]
	--,[Style]
	p.[ModelName] AS [Product Model Name],
	--,[LargePhoto]
	p.[EnglishDescription] AS [Product Description],
	--,[FrenchDescription]
	--,[ChineseDescription]
	--,[ArabicDescription]
	--,[HebrewDescription]
	--,[ThaiDescription]
	--,[GermanDescription]
	--,[JapaneseDescription]
	--,[TurkishDescription]
	--,[StartDate]
	--,[EndDate]
	ISNULL (p.[Status], 'Outdated') AS [Product Status] -- if it is a null value, it will change to outdated
  FROM [Project7].[dbo].[DimProduct] AS p
  LEFT JOIN [Project7].[dbo].[DimProductSubcategory] AS ps
  ON ps.ProductSubcategoryKey = p.ProductSubcategoryKey
  LEFT JOIN [Project7].[dbo].[DimProductCategory] AS pc
  ON ps.ProductCategoryKey = pc.ProductCategoryKey
  ORDER BY ProductKey ASC
