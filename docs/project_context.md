# Project Context

## Background

This project was reconstructed from SQL coursework completed for a database management systems course.

The original work existed as a set of PostgreSQL tables organized under an assignment-based schema. The tables were later moved into a professional schema named:

```text
customer_segmentation
```

The purpose of the reorganization was to preserve the technical work while presenting it as a clear, reproducible PostgreSQL portfolio project.

## Original Database Structure

The project contains one master customer table and five regional customer tables:

```text
customers
customers_na
customers_eu
customers_asia
customers_africa
customers_sa
```

The master `customers` table contains 40 customer records.

The five regional tables divide the same customers into geographic groups:

| Regional Table     | Region        | Row Count |
| ------------------ | ------------- | --------: |
| `customers_na`     | North America |        10 |
| `customers_eu`     | Europe        |        10 |
| `customers_asia`   | Asia          |        10 |
| `customers_africa` | Africa        |         5 |
| `customers_sa`     | South America |         5 |

The combined regional row count is 40, matching the master table.

## Dataset Attributes

Each customer record includes:

* customer ID;
* customer name;
* email address;
* phone number;
* street address;
* city;
* country;
* geographic region;
* postal code;
* registration date;
* total number of orders;
* customer lifetime value;
* last order date;
* customer segment.

The dataset includes two customer segments:

```text
Premium
Standard
```

## Project Interpretation

The table structure indicates that the original exercise focused on horizontal data segmentation.

Horizontal segmentation divides rows from a central table into smaller tables while preserving the same column structure.

In this project, the `customers` table acts as the master dataset, while each regional table contains customers from one geographic region.

For example:

```sql
SELECT *
FROM customer_segmentation.customers
WHERE region = 'North America';
```

This query returns the records used to construct the North American customer table.

## Reconstruction Process

The original tables were reviewed directly in PostgreSQL using pgAdmin 4.

The reconstruction process included:

1. inspecting all tables in the schema;
2. reviewing column names and data types;
3. checking primary keys and other constraints;
4. previewing records from the master and regional tables;
5. confirming table row counts;
6. checking for duplicate customer IDs;
7. checking for customers missing from the regional tables;
8. checking for regional customers absent from the master table;
9. comparing all 14 columns between the master and regional datasets;
10. creating business-oriented analytical queries.

A plain PostgreSQL backup was also created to preserve the original schema and data.

## Data Validation

Several validation checks were performed to confirm that the regional tables form an accurate partition of the master table.

### Duplicate check

Customer IDs from all regional tables were combined using `UNION ALL`.

The combined records were grouped by customer ID to identify IDs appearing more than once.

Result:

```text
0 duplicate customer IDs
```

### Missing-customer check

The master table was compared with the combined regional tables using a `LEFT JOIN`.

Result:

```text
0 customers missing from regional tables
```

### Extra-customer check

The combined regional customer IDs were compared with the master table.

Result:

```text
0 regional customers absent from the master table
```

### Full row comparison

The master table and the combined regional tables were compared using PostgreSQL `EXCEPT`.

The comparison was performed in both directions:

```text
Master table minus regional tables: 0 rows
Regional tables minus master table: 0 rows
```

This confirmed that all 14 columns match exactly.

## Constraint Findings

The original `customers` table contained a primary key on:

```text
customer_id
```

The original regional tables did not contain primary-key constraints.

This likely occurred because they were created using a process similar to:

```sql
CREATE TABLE customer_segmentation.customers_na AS
SELECT *
FROM customer_segmentation.customers
WHERE region = 'North America';
```

In PostgreSQL, `CREATE TABLE AS SELECT` copies the selected rows and resulting columns, but it does not automatically copy the original table constraints.

For the reconstructed project, primary keys were added to the regional tables after their creation.

This preserves uniqueness within each regional dataset while keeping the segmentation logic easy to understand.

## Analytical Layer

The project was expanded beyond table creation and validation to include customer analysis.

The analysis covers:

* customer count by region;
* total and average orders by region;
* total and average lifetime value by region;
* Premium versus Standard customer performance;
* segment distribution within each region;
* highest-value customers;
* average lifetime value per order;
* customer activity ranking;
* customer registration-year profiling.

## Key Business Findings

North America generated the highest total customer lifetime value.

Europe and Asia followed closely.

Premium customers substantially outperformed Standard customers in both average order count and average lifetime value.

Although Premium and Standard customers each represented half of the dataset, Premium customers contributed approximately 72% of total lifetime value.

All ten customers with the highest lifetime value belonged to the Premium segment.

South America showed strong average customer value despite having only five records.

## Repository Design Decisions

The repository separates the project into five SQL stages:

```text
01_schema_setup.sql
02_data_load.sql
03_regional_segmentation.sql
04_validation_queries.sql
05_customer_analysis.sql
```

This structure was chosen to make the workflow easy to follow and reproduce.

### Schema setup

The first script creates the project schema and master table.

### Data loading

The second script loads the 40 customer records.

### Regional segmentation

The third script generates the regional tables from the master dataset.

This avoids manually maintaining duplicate customer records in several setup files.

### Validation

The fourth script confirms that the regional segmentation is complete, mutually exclusive, and accurate.

### Analysis

The fifth script performs business-oriented customer analysis.

## Data and Backup Handling

The original PostgreSQL backup was retained locally as a recovery and reference file.

The repository uses clean SQL scripts as its primary reproducible source.

The raw backup does not need to be committed to GitHub because it duplicates the schema and data already represented in the SQL files.

The `data` folder therefore contains documentation explaining the data source and reconstruction approach.

## Limitations

The dataset contains only 40 customer records and was designed for educational use.

All customer registration dates fall within the same year, so long-term registration trend analysis is limited.

The project demonstrates regional segmentation using separate physical tables rather than PostgreSQL declarative partitioning.

The analysis results describe patterns within this educational dataset and should not be interpreted as findings from a production customer database.

## Portfolio Value

This project demonstrates practical experience with:

* PostgreSQL schema organization;
* relational table design;
* primary keys;
* data loading;
* horizontal segmentation;
* regional data organization;
* common table expressions;
* joins;
* set operations;
* aggregate analysis;
* data-integrity validation;
* SQL project documentation;
* GitHub repository organization.

It also shows how assignment-based SQL work can be reconstructed into a professional, reproducible portfolio project.
