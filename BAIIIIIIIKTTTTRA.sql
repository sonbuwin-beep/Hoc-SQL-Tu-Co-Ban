--BAI1:
SELECT 
    SalesTerritoryCountry,
    SalesTerritoryRegion,
    SalesTerritoryGroup 
FROM 
    DimSalesTerritory

--Câu 2:
--Từ bảng DimPromotion, trả về đúng 2 cột PromotionKey và English-PromotionName

SELECT 
    PromotionKey,
    EnglishPromotionName 
FROM 
    DimPromotion

--Câu 3:
--Trả về tất cả các cột trong bảng FactSalesQuota, sắp xếp theo thứ tự từ lớn đến bé với
--SalesAmountQuota

SELECT 
    * 
FROM 
    FactSalesQuota
ORDER BY 
    SalesAmountQuota DESC

--Câu 4:
--Trong bảng FactSalesQuota, trả về tất cả các bản ghi có date trong năm 2013 và
--SalesAmountQuota > 1tr. Sắp xếp theo thứ tự từ lớn đến bé với SalesAmountQuota, và từ
--bé đến lớn với EmployeeKey

SELECT 
    * 
FROM 
    FactSalesQuota
WHERE 
    YEAR(Date) = 2013 
    AND SalesAmountQuota > 1000000
ORDER BY 
    SalesAmountQuota DESC,
    EmployeeKey ASC

--Câu 5:
--Trong bảng DimProduct, trả về cột ProductKey, Color và StartDate. Các bản ghi thỏa
--mãn một trong các điều kiện sau:
--● StartDate trong năm 2012 và Class là M
--● StartDate trong năm 2013 và có màu đen

SELECT 
    ProductKey,
    Color,
    StartDate 
FROM 
    DimProduct
WHERE 
    (YEAR(StartDate) = 2012 AND Class = 'M')
    OR (YEAR(StartDate) = 2013 AND Color = 'BLACK')

--Câu 6:
--Trong bảng DimReseller, trả về cột ResellerKey, AnnualRevenue, YearOpened. Các bản
--ghi thỏa mãn một trong các điều kiện sau:
--● Annual Revenue nằm trong khoảng 20000 – 90000 và YearOpened trong khoảng
--1972 – 1978

--● Annual Revenue trong khoảng 100000 – 500000 và YearOpened trong khoảng
--1989 – 2000
--Sắp xếp các bản ghi với AnnualRevenue, YearOpened theo chiều giảm dần

SELECT 
    ResellerKey,
    AnnualRevenue,
    YearOpened 
FROM 
    DimReseller
WHERE 
    (AnnualRevenue BETWEEN 20000 AND 90000 AND YearOpened BETWEEN 1972 AND 1978)
    OR (AnnualRevenue BETWEEN 100000 AND 500000 AND YearOpened BETWEEN 1989 AND 2000)
ORDER BY 
    AnnualRevenue DESC,
    YearOpened DESC

--Câu 7:
--Trong bảng DimReseller, trả về các bản ghi có bank name thuộc một trong các giá trị sau
--International Security, Primary International, United Security, Primary Bank & Reserve,
--có AnnualSales lớn hơn 1tr và có MinPaymentAmount

SELECT 
    * 
FROM 
    DimReseller
WHERE 
    BankName IN ('International Security', 'Primary International', 'United Security', 'Primary Bank & Reserve') 
    AND MinPaymentAmount IS NOT NULL 
    AND AnnualSales > 1000000

--Câu 8:
--Trả về TOP 3 công ty có AnnualSales lớn nhất được thành lập trong thế kỉ 21. Biết các
--công ty này phải thuộc ProductLine là Road

SELECT 
    TOP 3 * 
FROM 
    DimReseller
WHERE 
    YearOpened >= 2001 
    AND YearOpened <= 2100 
    AND ProductLine = 'ROAD'
ORDER BY 
    AnnualSales DESC

--Câu 9:
--Trả về FullName, BaseRate (dữ liệu trong bảng DimEmployee) của TOP 5 nhân viên có
--SalesQuotaAmount cao nhất trong năm 2012

SELECT 
    TOP 5 
    CONCAT(FirstName, ' ', LastName) AS FullName,
    BaseRate,
    SalesAmountQuota 
FROM 
    DimEmployee
    INNER JOIN FactSalesQuota ON DimEmployee.EmployeeKey = FactSalesQuota.EmployeeKey
WHERE 
    YEAR(Date) = 2012
ORDER BY 
    SalesAmountQuota DESC

--Câu 10:
--Trong bảng DimProduct, trả về ProductName và Productkey của tất cả các sản phẩm có
--EnglishProductSubcategoryName (bảng DimProductSubcategory) bắt đầu bằng chữ S

SELECT 
    DimProduct.ProductKey,
    DimProduct.EnglishProductName AS ProductName
FROM 
    DimProduct 
    INNER JOIN DimProductSubcategory ON DimProduct.ProductSubcategoryKey = DimProductSubcategory.ProductSubcategoryKey
WHERE 
    DimProductSubcategory.EnglishProductSubcategoryName LIKE 'S%'

--Câu 11:
--Trong bảng DimCustomer, trả về tất cả các cột kèm theo một cột phân loại với logic như
--sau
--● Nếu EnglishCountryRegionName (trong bảng DimGeography) là France,
--Germany, United Kingdom, Australia thì trả về Europe
--● Nếu EnglishCountryRegionName là United States, Canada thì trả về America
--Sắp xếp các bản ghi theo Yearly Income từ bé đến lớn

SELECT 
    CASE 
        WHEN EnglishCountryRegionName IN ('France', 'Germany', 'United Kingdom', 'Australia') THEN 'Europe'
        WHEN EnglishCountryRegionName IN ('United States', 'Canada') THEN 'America'
        ELSE NULL
    END AS RegionClassification,
    DimCustomer.* 
FROM 
    DimCustomer 
    INNER JOIN DimGeography ON DimCustomer.GeographyKey = DimGeography.GeographyKey
ORDER BY 
    YearlyIncome ASC

--Câu 12:
--Tính tổng YearlyIncome (trong bảng DimCustomer), theo từng
--English-CountryRegionName (trong bảng DimGeography). Chỉ tính trên các khách hàng
--có EnglishEducation là Bachelors

SELECT 
    SUM(YearlyIncome) AS TotalYearlyIncome,
    EnglishCountryRegionName 
FROM 
    DimCustomer 
    INNER JOIN DimGeography ON DimCustomer.GeographyKey = DimGeography.GeographyKey
WHERE 
    EnglishEducation = 'Bachelors'
GROUP BY 
    EnglishCountryRegionName

--Câu 13:
--Trả về ngày mua (OrderDate trong bảng FactInternetSales) gần nhất cho từng
--EnglishProductCategoryName (bảng DimProductCategory)

SELECT 
    MAX(OrderDate) AS MostRecentOrderDate,
    EnglishProductCategoryName 
FROM 
    FactInternetSales 
    INNER JOIN DimProduct ON FactInternetSales.ProductKey = DimProduct.ProductKey
    INNER JOIN DimProductSubcategory ON DimProduct.ProductSubcategoryKey = DimProductSubcategory.ProductSubcategoryKey
    INNER JOIN DimProductCategory ON DimProductSubcategory.ProductCategoryKey = DimProductCategory.ProductCategoryKey
GROUP BY 
    EnglishProductCategoryName

--Câu 14:
--Trả về tổng doanh số trong năm 2011 của các khách hàng nam theo từng
--EnglishProductCategoryName (bảng DimProductCategory) và SalesTerritory-Country
--(trong bảng DimSalesTerritory). Chỉ trả về những bản ghi có tổng doanh số > 1000

SELECT 
    DimProductCategory.EnglishProductCategoryName,
    DimSalesTerritory.SalesTerritoryCountry,
    SUM(FactInternetSales.SalesAmount) AS TotalSales
FROM 
    DimCustomer 
    INNER JOIN DimGeography ON DimCustomer.GeographyKey = DimGeography.GeographyKey
    INNER JOIN DimSalesTerritory ON DimSalesTerritory.SalesTerritoryKey = DimGeography.SalesTerritoryKey
    INNER JOIN FactInternetSales ON DimCustomer.CustomerKey = FactInternetSales.CustomerKey
    INNER JOIN DimProduct ON FactInternetSales.ProductKey = DimProduct.ProductKey
    INNER JOIN DimProductSubcategory ON DimProduct.ProductSubcategoryKey = DimProductSubcategory.ProductSubcategoryKey
    INNER JOIN DimProductCategory ON DimProductSubcategory.ProductCategoryKey = DimProductCategory.ProductCategoryKey
WHERE 
    DimCustomer.Gender = 'M'
    AND YEAR(FactInternetSales.OrderDate) = 2011
GROUP BY 
    DimProductCategory.EnglishProductCategoryName,
    DimSalesTerritory.SalesTerritoryCountry
HAVING 
    SUM(FactInternetSales.SalesAmount) > 1000

--Câu 15:
-- a. Trả về các bản ghi trong bảng FactFinance có các cột sau:
-- ● FinanceKey, Amount, OrganizationName, DepartmentGroupName, ScenarioName, 
--   AccountDescription, AccountType.

SELECT 
    F.FinanceKey,
    F.Amount,
    O.OrganizationName,
    D.DepartmentGroupName,
    S.ScenarioName,
    A.AccountDescription,
    A.AccountType
FROM 
    FactFinance AS F
    INNER JOIN DimOrganization AS O ON F.OrganizationKey = O.OrganizationKey
    INNER JOIN DimDepartmentGroup AS D ON F.DepartmentGroupKey = D.DepartmentGroupKey
    INNER JOIN DimScenario AS S ON F.ScenarioKey = S.ScenarioKey
    INNER JOIN DimAccount AS A ON F.AccountKey = A.AccountKey

-- b. Trả về một bảng với mẫu như dưới đây:
--   Phân loại | Trung bình chi tiêu | Trung bình số lượng đơn

SELECT 
    A.AccountType AS [Phân loại],
    AVG(F.Amount) AS [Trung bình chi tiêu],
    COUNT(F.FinanceKey) AS [Trung bình số lượng đơn]
FROM 
    FactFinance AS F
    INNER JOIN DimAccount AS A ON F.AccountKey = A.AccountKey
GROUP BY 
    A.AccountType
