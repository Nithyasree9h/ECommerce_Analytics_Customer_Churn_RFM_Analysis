-- Check 1- Missing customer id --
Select count(*) as Missing_CustomerID from dbo.RetailCombined
where Customer_ID IS NULL;

-- Check 2- Negative or Zero Quantity --
Select count(*) as  Negative_Qty from dbo.RetailCombined
where Quantity<=0;

-- Check 3- Missing Description --
Select count(*) as Missing_Description from dbo.RetailCombined
where Description IS NULL;

-- Check 4- Exact Duplicate Rows --
Select Invoice, StockCode, Description, Quantity, InvoiceDate, Price, Customer_ID, Country,
count(*) as ExactDupeCount
from dbo.RetailCombined
Group by Invoice, StockCode, Description, Quantity, InvoiceDate, Price, Customer_ID, Country
Having count(*)>1;



