-- Deduplicate and produce the final cleaned table --
With Deduped As(
	Select * ,
	ROW_NUMBER() OVER (
		PARTITION BY Invoice, StockCode, Description, Quantity, InvoiceDate, Price, Customer_ID, Country
		Order by (Select Null)
		) AS RowNum
	From dbo.RetailCombined
)
Select Invoice, StockCode, Description, Quantity, InvoiceDate, Price, Customer_ID, Country, SourceSheet
Into dbo.RetailCleaned
From Deduped
Where RowNum=1;

