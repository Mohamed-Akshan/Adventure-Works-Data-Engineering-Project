/*
========================================================
Project : AdventureWorks Data Engineering
Author  : Mohamed Akshan
Service : Azure Synapse Analytics
Layer   : Gold

Description:
Creates analytical views over transformed Parquet files
stored in the Silver layer of Azure Data Lake Storage.

Architecture:
Silver Layer -> Serverless SQL -> Gold Views
========================================================
*/

-- Verify current database
SELECT DB_NAME() AS CurrentDatabase;
GO


-- Create Gold schema
IF SCHEMA_ID('gold') IS NULL
    EXEC('CREATE SCHEMA gold');
GO


-- Create database master key if required.
-- Execute separately using your own secure password.
-- Never commit the actual password to GitHub.

-- CREATE MASTER KEY ENCRYPTION BY PASSWORD = '<PASSWORD>';


-- Create managed identity credential
IF NOT EXISTS (
    SELECT 1
    FROM sys.database_scoped_credentials
    WHERE name = 'cred_akshan'
)
BEGIN
    CREATE DATABASE SCOPED CREDENTIAL cred_akshan
    WITH IDENTITY = 'Managed Identity';
END;
GO


-- Create Silver external data source
IF NOT EXISTS (
    SELECT 1
    FROM sys.external_data_sources
    WHERE name = 'source_silver'
)
BEGIN
    CREATE EXTERNAL DATA SOURCE source_silver
    WITH (
        LOCATION = 'https://awstoragedatalake26.blob.core.windows.net/silver',
        CREDENTIAL = cred_akshan
    );
END;
GO


-- =====================================================
-- CALENDAR VIEW
-- =====================================================

CREATE OR ALTER VIEW gold.calendar
AS
SELECT *
FROM OPENROWSET(
    BULK 'AdventureWorks_Calendar/*.parquet',
    DATA_SOURCE = 'source_silver',
    FORMAT = 'PARQUET'
) AS calendar_data;
GO


-- =====================================================
-- CUSTOMERS VIEW
-- =====================================================

CREATE OR ALTER VIEW gold.customers
AS
SELECT *
FROM OPENROWSET(
    BULK 'AdventureWorks_Customers/*.parquet',
    DATA_SOURCE = 'source_silver',
    FORMAT = 'PARQUET'
) AS customer_data;
GO


-- =====================================================
-- PRODUCTS VIEW
-- =====================================================

CREATE OR ALTER VIEW gold.products
AS
SELECT *
FROM OPENROWSET(
    BULK 'AdventureWorks_Products/*.parquet',
    DATA_SOURCE = 'source_silver',
    FORMAT = 'PARQUET'
) AS product_data;
GO


-- =====================================================
-- RETURNS VIEW
-- =====================================================

CREATE OR ALTER VIEW gold.returns
AS
SELECT *
FROM OPENROWSET(
    BULK 'AdventureWorks_Returns/*.parquet',
    DATA_SOURCE = 'source_silver',
    FORMAT = 'PARQUET'
) AS return_data;
GO


-- =====================================================
-- SALES VIEW
-- =====================================================

CREATE OR ALTER VIEW gold.sales
AS
SELECT *
FROM OPENROWSET(
    BULK 'AdventureWorks_Sales/*.parquet',
    DATA_SOURCE = 'source_silver',
    FORMAT = 'PARQUET'
) AS sales_data;
GO


-- =====================================================
-- PRODUCT SUBCATEGORIES VIEW
-- =====================================================

CREATE OR ALTER VIEW gold.subcat
AS
SELECT *
FROM OPENROWSET(
    BULK 'AdventureWorks_SUbCategories/*.parquet',
    DATA_SOURCE = 'source_silver',
    FORMAT = 'PARQUET'
) AS subcategory_data;
GO


-- =====================================================
-- TERRITORIES VIEW
-- =====================================================

CREATE OR ALTER VIEW gold.territories
AS
SELECT *
FROM OPENROWSET(
    BULK 'AdventureWorks_Territories/*.parquet',
    DATA_SOURCE = 'source_silver',
    FORMAT = 'PARQUET'
) AS territory_data;
GO


-- =====================================================
-- VALIDATE GOLD VIEWS
-- =====================================================

SELECT TOP 10 * FROM gold.calendar;
SELECT TOP 10 * FROM gold.customers;
SELECT TOP 10 * FROM gold.products;
SELECT TOP 10 * FROM gold.returns;
SELECT TOP 10 * FROM gold.sales;
SELECT TOP 10 * FROM gold.subcat;
SELECT TOP 10 * FROM gold.territories;
GO