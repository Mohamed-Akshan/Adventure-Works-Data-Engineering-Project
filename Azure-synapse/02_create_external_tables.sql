/*
========================================================
Project : AdventureWorks Data Engineering
Author  : Mohamed Akshan
Service : Azure Synapse Analytics
Layer   : Gold

Description:
Creates external tables using CETAS to persist curated
analytical datasets in the Gold storage container.

Prerequisite:
Execute 01_create_gold_views.sql first.
========================================================
*/

SELECT DB_NAME() AS CurrentDatabase;
GO


-- =====================================================
-- GOLD EXTERNAL DATA SOURCE
-- =====================================================

IF NOT EXISTS (
    SELECT 1
    FROM sys.external_data_sources
    WHERE name = 'source_gold'
)
BEGIN
    CREATE EXTERNAL DATA SOURCE source_gold
    WITH (
        LOCATION = 'https://awstoragedatalake26.blob.core.windows.net/gold',
        CREDENTIAL = cred_akshan
    );
END;
GO


-- =====================================================
-- PARQUET FILE FORMAT
-- =====================================================

IF NOT EXISTS (
    SELECT 1
    FROM sys.external_file_formats
    WHERE name = 'format_parquet'
)
BEGIN
    CREATE EXTERNAL FILE FORMAT format_parquet
    WITH (
        FORMAT_TYPE = PARQUET,
        DATA_COMPRESSION =
            'org.apache.hadoop.io.compress.SnappyCodec'
    );
END;
GO


-- =====================================================
-- CREATE EXTERNAL SALES TABLE
-- =====================================================

-- The destination folder must be empty before
-- executing the CETAS operation.

CREATE EXTERNAL TABLE gold.extsales
WITH (
    LOCATION = 'extsales/',
    DATA_SOURCE = source_gold,
    FILE_FORMAT = format_parquet
)
AS
SELECT *
FROM gold.sales;
GO


-- =====================================================
-- VALIDATE EXTERNAL TABLE
-- =====================================================

SELECT TOP 100 *
FROM gold.extsales;
GO


-- Compare source and external table record counts

SELECT COUNT_BIG(*) AS SourceRecordCount
FROM gold.sales;

SELECT COUNT_BIG(*) AS ExternalRecordCount
FROM gold.extsales;
GO