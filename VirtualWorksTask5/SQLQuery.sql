CREATE DATABASE GeospatialAnalyticsDB;
USE GeospatialAnalyticsDB;


SELECT *, '1' AS sourcesheet INTO dbo.CombinedGeospatial FROM dbo.iowa_liquor_sales_1
UNION ALL
SELECT *, '2' AS sourcesheet FROM dbo.iowa_liquor_sales_2
UNION ALL
SELECT *, '3' AS sourcesheet FROM dbo.iowa_liquor_sales_3
UNION ALL
SELECT *, '4' AS sourcesheet FROM dbo.iowa_liquor_sales_4;