WITH shippedproduct as (select SupplierID,ProductName,Price from Products),
suppliers_by_product as (select Suppliers.SupplierName,shippedproduct.SupplierID,shippedproduct.ProductName,shippedproduct.Price from shippedproduct
LEFT JOIN Suppliers
ON Suppliers.SupplierID = shippedproduct.SupplierID)

select SupplierName,sum(Price) as total_amount_by_supplier from suppliers_by_product
group by SupplierName
;
