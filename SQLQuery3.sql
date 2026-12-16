--Confirm the Conversion worked cleanly--
Select count(*) as ROWS from dbo.RetailCombined;
Select count(*) as Failed_Dates from dbo.RetailCombined where InvoiceDate IS NULL;
Select count(*) as Failed_Prices from dbo.RetailCombined where Price IS NULL;
