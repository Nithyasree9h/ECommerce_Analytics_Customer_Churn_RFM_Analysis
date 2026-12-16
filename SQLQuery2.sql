CREATE DATABASE EcommerceCostumerAnalytics

Select Count(*) AS Rows_2009_2010 FROM dbo.[Year 2009-2010];
Select Count(*) AS Rows_2010_2011 FROM dbo.[Year 2010-2011];

Select Invoice, StockCode, Description, Quantity,
Coalesce(
		TRY_CONVERT(datetime2,InvoiceDate,120),
		TRY_CONVERT(datetime2,InvoiceDate,105)
		) AS InvoiceDate,

		TRY_CONVERT(decimal(10,2),Price) AS Price,
		Customer_ID, Country,'2009-2010' AS SourceSheet
INTO dbo.RetailCombined
FROM dbo.[Year 2009-2010]

UNION ALL

Select Invoice, StockCode, Description, Quantity,
Coalesce(
		TRY_CONVERT(datetime2,InvoiceDate,120),
		TRY_CONVERT(datetime2,InvoiceDate,105)
		) AS InvoiceDate,

		TRY_CONVERT(decimal(10,2),Price) AS Price,
		Customer_ID, Country,'2010-2011' AS SourceSheet

FROM dbo.[Year 2010-2011];







