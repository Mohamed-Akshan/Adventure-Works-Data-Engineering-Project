
# AdventureWorks | Azure End-to-End Data Engineering

An end-to-end cloud data engineering project designed to transform raw business datasets into structured, analytics-ready information using Microsoft Azure and the Medallion Architecture.

![Microsoft Azure](https://img.shields.io/badge/Microsoft_Azure-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white)
![Python](https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white)
![Apache Spark](https://img.shields.io/badge/Apache_Spark-E25A1C?style=for-the-badge&logo=apachespark&logoColor=white)
![Databricks](https://img.shields.io/badge/Databricks-FF3621?style=for-the-badge&logo=databricks&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-4479A1?style=for-the-badge&logo=postgresql&logoColor=white)
![Power BI](https://img.shields.io/badge/Power_BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)

---

## Table of Contents

- [Project Overview](#project-overview)
- [Business Problem](#business-problem)
- [Project Objectives](#project-objectives)
- [Solution Architecture](#solution-architecture)
- [Technology Stack](#technology-stack)
- [Dataset](#dataset)
- [Implementation](#implementation)
- [Repository Structure](#repository-structure)
- [Security and Access Management](#security-and-access-management)
- [Engineering Challenges](#engineering-challenges)
- [Key Learning Outcomes](#key-learning-outcomes)
- [Future Enhancements](#future-enhancements)
- [Author](#author)
- [Acknowledgements](#acknowledgements)

---

## Project Overview

This project demonstrates how Microsoft Azure services can
be integrated to build a structured cloud data engineering
pipeline using the AdventureWorks business dataset.

The solution covers data ingestion, cloud storage, data
transformation and analytical serving through a Bronze,
Silver and Gold Medallion Architecture.

A key focus of this project is transitioning from static
data ingestion to a reusable, metadata-driven pipeline
using Azure Data Factory.

The project also explores how curated datasets can be
made available to business intelligence tools through
Azure Synapse Analytics.

---

## Business Problem

Organisations generate data across multiple business
functions, including sales, customers, products,
returns and geographical territories.

When these datasets remain fragmented across different
files and systems, generating consistent business
reports becomes time-consuming and difficult to maintain.

Traditional manual data processing introduces several
challenges:

- Repetitive data extraction and transformation.
- Inconsistent data formats and schemas.
- Limited reusability of data ingestion workflows.
- Increased dependency on manual processing.
- Difficulty accessing reliable analytical information.
- Inefficient preparation of business reports.

The challenge is to establish a structured data
engineering architecture that integrates these datasets
and prepares them for analytical consumption.

---

## Project Objectives

- Design an end-to-end Azure data engineering architecture.
- Ingest multiple datasets using Azure Data Factory.
- Develop a reusable, parameterised ingestion pipeline.
- Implement metadata-driven ingestion using Lookup and
  ForEach activities.
- Organise cloud storage using the Medallion Architecture.
- Transform raw datasets using PySpark and Azure Databricks.
- Create analytical SQL views using Azure Synapse Analytics.
- Explore external table creation using CETAS.
- Establish a foundation for downstream Power BI reporting.
- Apply appropriate cloud security and access management.

---

## Solution Architecture

The architecture separates data ingestion, storage,
transformation and analytical serving into distinct
engineering stages.

```mermaid
flowchart TD
    A["GitHub - AdventureWorks CSV Files"]

    B["Azure Data Factory"]
    C["Metadata Lookup"]
    D["ForEach Activity"]
    E["Parameterized Copy Data Activity"]

    F[("Bronze Layer - Raw Data")]

    G["Azure Databricks - PySpark"]

    H[("Silver Layer - Transformed Parquet Data")]

    I["Azure Synapse Analytics - Serverless SQL"]

    J["Gold Schema - Analytical SQL Views"]

    K[("Gold Storage - CETAS External Tables")]

    L["Power BI - Business Intelligence"]

    A --> B
    B --> C
    C --> D
    D --> E
    E --> F
    F --> G
    G --> H
    H --> I
    I --> J
    J --> K
    J -. Reporting Integration .-> L
    K -. Reporting Integration .-> L

    classDef source fill:#263238,stroke:#78909c,color:#fff
    classDef azure fill:#0078d4,stroke:#005a9e,color:#fff
    classDef bronze fill:#8c6239,stroke:#cd7f32,color:#fff
    classDef silver fill:#546e7a,stroke:#b0bec5,color:#fff
    classDef gold fill:#8a6d1d,stroke:#e6c65c,color:#fff
    classDef spark fill:#a83224,stroke:#ff3621,color:#fff
    classDef bi fill:#f2c811,stroke:#c7a000,color:#111

    class A source
    class B,C,D,E,I azure
    class F bronze
    class G spark
    class H silver
    class J,K gold
    class L bi
```

### Architecture Components

| Component | Responsibility |
| :--- | :--- |
| GitHub | Source CSV datasets and ingestion metadata |
| Azure Data Factory | Data ingestion and pipeline orchestration |
| Azure Data Lake Storage Gen2 | Centralised cloud data storage |
| Azure Databricks | Distributed data transformation |
| Azure Synapse Analytics | SQL-based analytical serving |
| Power BI | Downstream business intelligence and reporting |

---

## Technology Stack

| Category | Technology |
| :--- | :--- |
| Cloud Platform | Microsoft Azure |
| Data Orchestration | Azure Data Factory |
| Cloud Storage | Azure Data Lake Storage Gen2 |
| Data Processing | Azure Databricks |
| Distributed Processing | Apache Spark |
| Programming Languages | Python, PySpark, SQL |
| Analytical Serving | Azure Synapse Serverless SQL |
| Source File Format | CSV |
| Processed File Format | Apache Parquet |
| Architecture | Bronze, Silver and Gold |
| Business Intelligence | Microsoft Power BI |
| Version Control | Git and GitHub |
| Authentication | Azure Managed Identity |

---

## Dataset

The project uses the AdventureWorks sample business
dataset, representing typical sales and operational
activities within a retail organisation.

| Dataset | Description |
| :--- | :--- |
| Calendar | Dates and time-based analytical information |
| Customers | Customer records and demographic information |
| Products | Product details and attributes |
| Product Categories | Product category classifications |
| Product Subcategories | Detailed product classifications |
| Sales | Historical sales transactions |
| Returns | Product return transactions |
| Territories | Geographical sales territories |

The source datasets are maintained in the `Data/`
directory of this repository.

These datasets provide a foundation for analysing
sales performance, customer behaviour, product
performance and regional business activities.

---

## Implementation

### Phase 01 — Azure Environment Setup

The cloud infrastructure is organised around the
following Azure services:

- Azure Resource Group
- Azure Data Factory
- Azure Data Lake Storage Gen2
- Azure Databricks Workspace
- Azure Synapse Analytics Workspace

Azure Data Lake Storage is organised into three
containers representing the Medallion Architecture.

```text
Azure Data Lake Storage Gen2
|
|-- bronze/
|-- silver/
`-- gold/
```

This separation establishes clear responsibilities
for raw, transformed and curated data.

---

### Phase 02 — Static Data Ingestion

The initial implementation uses Azure Data Factory
to establish a basic source-to-destination ingestion
workflow.

This phase focuses on understanding:

- Linked services.
- HTTP source connections.
- Azure Data Lake Storage connections.
- Source and destination datasets.
- Copy Data activities.
- Pipeline execution and monitoring.

The AdventureWorks CSV files are retrieved from
GitHub and copied into the Bronze storage layer.

While effective for individual datasets, static
pipelines require repeated configuration when
additional source files are introduced.

---

### Phase 03 — Dynamic and Metadata-Driven Ingestion

The static ingestion workflow is extended into a
dynamic pipeline to improve reusability and reduce
repeated configuration.

Instead of creating a separate pipeline for every
dataset, the solution uses metadata to determine
the source file and its corresponding destination.

#### Pipeline Workflow

```mermaid
flowchart LR
    A["Metadata JSON"] --> B["Lookup Activity"]
    B --> C["ForEach Activity"]
    C --> D["Copy Data Activity"]
    D --> E[("Bronze Storage")]

    F["Dynamic Source URL"] --> D
    G["Dynamic Sink Folder"] --> D
    H["Dynamic Sink Filename"] --> D
```

#### Pipeline Parameters

| Parameter | Purpose |
| :--- | :--- |
| `p_rel_url` | Defines the relative source file URL |
| `p_sink_folder` | Defines the destination storage folder |
| `p_sink_file` | Defines the destination filename |

#### Dynamic Expressions

```text
@activity('LookupGit').output.value
```

Used to provide the metadata array to the ForEach
activity when the Lookup activity is configured
to return multiple rows.

```text
@item().p_rel_url
```

Retrieves the source URL for the current iteration.

```text
@item().p_sink_folder
```

Retrieves the destination folder.

```text
@item().p_sink_file
```

Retrieves the destination filename.

#### Benefits

- Reusable ingestion workflow.
- Metadata-driven source configuration.
- Reduced duplication of pipeline activities.
- Simplified onboarding of additional datasets.
- Improved maintainability.
- Centralised ingestion configuration.

This phase demonstrates the progression from
individual static ingestion workflows to a
more flexible engineering approach.

---

### Phase 04 — Bronze Layer

The Bronze layer acts as the initial landing zone
for data ingested from the source system.

Its primary responsibility is to retain source
datasets before downstream transformations.

```text
bronze/
|
|-- AdventureWorks_Calendar/
|-- AdventureWorks_Customers/
|-- AdventureWorks_Products/
|-- AdventureWorks_ProductCategories/
|-- AdventureWorks_ProductSubcategories/
|-- AdventureWorks_Sales/
|-- AdventureWorks_Returns/
`-- AdventureWorks_Territories/
```

#### Responsibilities

- Store ingested source data.
- Preserve the original dataset structure.
- Separate source ingestion from transformation.
- Provide a consistent input for downstream processing.

---

### Phase 05 — Silver Layer

Azure Databricks and PySpark provide the transformation
layer of the architecture.

The Silver layer is designed to contain structured
datasets prepared for analytical consumption.

#### Transformation Workflow

```mermaid
flowchart LR
    A[("Bronze CSV Data")]
    B["Read Source Data"]
    C["Inspect Schema"]
    D["Transform Data"]
    E["Write Parquet"]
    F[("Silver Layer")]

    A --> B --> C --> D --> E --> F
```

#### Transformation Responsibilities

- Read source datasets from Azure Data Lake Storage.
- Inspect dataset schemas and data types.
- Apply required data transformations.
- Prepare structured datasets for downstream analytics.
- Store processed datasets in Apache Parquet format.
- Separate transformed data from raw source files.

Apache Parquet provides a columnar storage format
suited to analytical workloads.

The Databricks notebook containing the transformation
implementation is included in this repository.

---

### Phase 06 — Gold Layer and Analytical Serving

Azure Synapse Analytics provides the SQL-based
analytical serving layer.

Serverless SQL enables analytical queries over
processed Parquet datasets stored in Azure
Data Lake Storage.

A dedicated `gold` schema organises the analytical
views.

#### Analytical Views

| SQL View | Purpose |
| :--- | :--- |
| `gold.calendar` | Time-based analytics |
| `gold.customers` | Customer information |
| `gold.products` | Product information |
| `gold.returns` | Product return analytics |
| `gold.sales` | Sales transaction analytics |
| `gold.subcat` | Product subcategory information |
| `gold.territories` | Regional sales analytics |

#### Example: Creating an Analytical View

```sql
CREATE OR ALTER VIEW gold.sales
AS
SELECT *
FROM OPENROWSET(
    BULK 'AdventureWorks_Sales/*.parquet',
    DATA_SOURCE = 'source_silver',
    FORMAT = 'PARQUET'
) AS sales_data;
GO
```

This approach enables SQL-based access to prepared
datasets without requiring a traditional data
warehouse table for every dataset.

---

### Phase 07 — External Tables Using CETAS

The project also explores Create External Table
As Select (CETAS) to persist analytical query
results in the Gold storage layer.

```sql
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
```

Unlike a SQL view, which queries existing datasets,
CETAS writes the query results into external
storage and creates table metadata for accessing
those results.

#### Benefits

- Persistence of curated analytical datasets.
- Separation of analytical output from transformed data.
- Reusable external table definitions.
- Support for downstream analytical workloads.

---

### Phase 08 — Business Intelligence Integration

The analytical serving layer is designed to
support Microsoft Power BI.

Potential business reporting areas include:

| Business Area | Analytical Questions |
| :--- | :--- |
| Sales Performance | How does sales performance change over time? |
| Product Analytics | Which products generate the highest sales? |
| Customer Analytics | Which customer segments contribute most to sales? |
| Regional Analytics | Which territories perform best? |
| Return Analytics | Which products have higher return activity? |

#### Intended Reporting Workflow

```mermaid
flowchart LR
    A[("Silver Parquet Data")]
    B["Synapse Serverless SQL"]
    C["Gold Analytical Views"]
    D["Power BI Semantic Model"]
    E["Interactive Business Dashboards"]

    A --> B --> C --> D --> E
```

**Implementation status:** The Power BI reporting
integration is a downstream extension of the
data engineering architecture.

---

## Repository Structure

```text
Adventure-Works-Data-Engineering-Project/
|
|-- Data/
|   `-- AdventureWorks source CSV datasets
|
|-- Azure-Data-Factory/
|   `-- git.json
|
|-- Azure-Databricks/
|   `-- silver_layer.ipynb
|
|-- Azure-Synapse/
|   |-- 01_create_gold_views.sql
|   `-- 02_create_external_tables.sql
|
|-- .gitignore
`-- README.md
```

### Repository Components

| File | Description |
| :--- | :--- |
| `Data/` | AdventureWorks source datasets |
| `git.json` | Metadata configuration for dynamic ingestion |
| `silver_layer.ipynb` | PySpark transformation notebook |
| `01_create_gold_views.sql` | Analytical SQL view definitions |
| `02_create_external_tables.sql` | CETAS external table implementation |
| `.gitignore` | Excludes credentials and unnecessary local files |
| `README.md` | Project documentation |

---

## Security and Access Management

Cloud data engineering requires appropriate
authentication and authorisation across services.

The project explores Azure Managed Identity and
database-scoped credentials for accessing external
storage through Azure Synapse Analytics.

```sql
CREATE DATABASE SCOPED CREDENTIAL cred_akshan
WITH IDENTITY = 'Managed Identity';
GO
```

External data sources provide named references
to the Silver and Gold storage containers.

### Security Considerations

- Azure Managed Identity authentication.
- Role-based access control.
- Appropriate storage access permissions.
- Database-scoped credentials.
- Separation of storage and analytical access.
- Avoidance of hardcoded passwords and access keys.

Sensitive credentials, access tokens, storage
account keys and database master key passwords
are intentionally excluded from this repository.

---

## Engineering Challenges

### 1. Transitioning from Static to Dynamic Pipelines

**Challenge**

Static ingestion required separate configurations
for individual source datasets.

**Approach**

Introduced pipeline parameters, metadata Lookup
and ForEach activities to support reusable
source-to-destination ingestion.

**Learning Outcome**

Metadata-driven workflows reduce repeated
configuration and improve pipeline maintainability.

### 2. Lookup Output and ForEach Configuration

**Challenge**

The ForEach activity requires an array, while
Lookup output can return a single object depending
on its configuration.

**Approach**

Investigated the Lookup output structure and the
difference between single-row and multiple-row
results.

**Learning Outcome**

Understanding activity output structures is
essential when connecting orchestration activities
through dynamic expressions.

### 3. Databricks Storage Access

**Challenge**

Serverless compute introduced restrictions on
traditional Spark configuration-based storage
authentication.

**Approach**

Investigated Unity Catalog, managed identities,
storage credentials and external locations as
alternative access mechanisms.

**Learning Outcome**

Cloud data access requires selecting an
authentication approach compatible with the
compute environment.

### 4. Synapse and Storage Authentication

**Challenge**

Analytical views depend on valid storage access
and correctly configured external data sources.

**Approach**

Investigated database-scoped credentials,
managed identity authentication and explicit
external data source references.

**Learning Outcome**

Reliable analytical serving depends on both
correct SQL definitions and appropriate
cloud permissions.

---

## Key Learning Outcomes

Through this project, I developed practical
knowledge in the following areas:

### Data Engineering

- End-to-end data pipeline architecture.
- ETL and ELT engineering concepts.
- Static and dynamic data ingestion.
- Metadata-driven pipeline orchestration.
- Medallion Architecture.
- Cloud-based data transformation.
- Columnar data storage.
- Analytical serving and external tables.

### Cloud Engineering

- Integration of Microsoft Azure services.
- Cloud storage organisation.
- Managed identity authentication.
- Storage credentials and access permissions.
- Service configuration and troubleshooting.
- Serverless analytical processing.

### Software Engineering

- Reusable workflow design.
- Parameterisation and configuration management.
- Separation of engineering responsibilities.
- Debugging and troubleshooting.
- Version control and technical documentation.

### Business Intelligence

- Preparing data for analytical consumption.
- Connecting engineering architecture with
  business reporting requirements.
- Understanding the relationship between reliable
  data and meaningful business decisions.

---

## Future Enhancements

The following enhancements represent opportunities
to extend the current architecture:

- Incremental data ingestion.
- Automated pipeline scheduling and triggers.
- Data quality validation and monitoring.
- Schema validation and drift handling.
- Pipeline failure notifications.
- Automated retry and recovery mechanisms.
- Dimensional data modelling.
- Completed interactive Power BI dashboards.
- CI/CD integration for Azure resources.
- Infrastructure as Code using Terraform or Bicep.
- Cloud resource monitoring and cost optimisation.

These enhancements are planned extensions and
are not presented as implemented features.

---

## Author

### Mohamed Akshan

**Data Engineering | AI/ML Engineering**

BSc (Hons) Data Science — First Class Honours  
Cardiff Metropolitan University

I am interested in building reliable data
engineering architectures and intelligent AI
applications that address real-world business
challenges.

My work focuses on connecting data ingestion,
transformation, analytics and artificial intelligence
to develop practical, maintainable solutions.

[![Portfolio](https://img.shields.io/badge/Portfolio-000000?style=for-the-badge&logo=vercel&logoColor=white)](https://mohamed-akshan-portfolio.vercel.app/)

[![LinkedIn](https://img.shields.io/badge/LinkedIn-0077B5?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/akshan-mohamed-ashraf)

[![GitHub](https://img.shields.io/badge/GitHub-181717?style=for-the-badge&logo=github&logoColor=white)](https://github.com/Mohamed-Akshan)

---

## Acknowledgements

This project was developed as a hands-on learning
implementation of modern Azure data engineering
concepts using the AdventureWorks sample dataset.

The implementation was informed by Azure data
engineering learning resources and official
Microsoft documentation.

### References

- [Azure Data Factory Documentation](https://learn.microsoft.com/en-us/azure/data-factory/)
- [Azure Data Lake Storage Documentation](https://learn.microsoft.com/en-us/azure/storage/blobs/data-lake-storage-introduction)
- [Azure Databricks Documentation](https://learn.microsoft.com/en-us/azure/databricks/)
- [Azure Synapse Analytics Documentation](https://learn.microsoft.com/en-us/azure/synapse-analytics/)
- [Apache Spark Documentation](https://spark.apache.org/docs/latest/)
- [Power BI Documentation](https://learn.microsoft.com/en-us/power-bi/)

---

<p align="center">
  <b>From Raw Data to Meaningful Business Insights.</b>
</p>

<p align="center">
  Designed and documented by Mohamed Akshan
</p>
