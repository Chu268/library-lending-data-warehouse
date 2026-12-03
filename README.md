# Library Lending Data Warehouse

A group data engineering project that turns library lending transactions into a MySQL star schema for reporting. My individual SQL task extracts one record per book from the operational database.

## Warehouse design

`FactLoan` stores loan records and connects to `DimMember`, `DimBook`, `DimTime`, and `DimStaff`. The reporting queries examine borrowing volume, overdue returns, seasonality, genre popularity, membership tiers, and staff workload.

| File | Start here if you want to… |
| --- | --- |
| [library-model.erd](library-model.erd) | Inspect the data model in ER Assistant |
| [warehouse-schema.sql](warehouse-schema.sql) | See the tables, keys, and relationships |
| [warehouse-analytics.sql](warehouse-analytics.sql) | Review the eight reporting analyses |
| [individual-sql-extraction.sql](individual-sql-extraction.sql) | See my book-level extraction query |

## Run the SQL

Use a disposable MySQL environment. The schema script drops and recreates its named warehouse database. After creating the schema, load compatible rows into the dimensions and fact table before running the analytics. The individual extraction runs against the separate operational database. This repo contains schema and analysis files. It does not contain the operational data or a warehouse load package.

## Presentation and report

- [Warehouse presentation](library-warehouse-slides.pptx) for an overview of the group design
- [Warehouse design report](warehouse-design-report.docx) for the model and analysis documentation
