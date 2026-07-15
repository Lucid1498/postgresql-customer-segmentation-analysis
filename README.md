# PostgreSQL Customer Segmentation Analysis

A PostgreSQL portfolio project focused on regional customer segmentation, horizontal table partitioning, data validation, and customer-value analysis.

The project organizes a global customer dataset into region-specific tables, verifies that the regional subsets accurately reconstruct the master dataset, and analyzes customer behavior across regions and customer segments.

## Project Overview

The database contains a central `customers` table with 40 customer records distributed across five geographic regions:

* North America
* Europe
* Asia
* Africa
* South America

Each regional table represents a horizontal subset of the master customer table.

The project demonstrates how PostgreSQL can be used to:

* create and organize a dedicated database schema;
* segment a master table by geographic region;
* validate the completeness and exclusivity of regional subsets;
* combine partitioned datasets using `UNION ALL`;
* compare datasets using `EXCEPT`;
* analyze customer lifetime value and order behavior;
* identify high-value customers and regional performance patterns.

## Database Structure

Schema:

```text
customer_segmentation
```

Tables:

| Table              | Description              | Rows |
| ------------------ | ------------------------ | ---: |
| `customers`        | Master customer dataset  |   40 |
| `customers_na`     | North American customers |   10 |
| `customers_eu`     | European customers       |   10 |
| `customers_asia`   | Asian customers          |   10 |
| `customers_africa` | African customers        |    5 |
| `customers_sa`     | South American customers |    5 |

The five regional tables contain a total of 40 rows, matching the master customer table.

## Customer Attributes

Each customer record contains the following information:

* customer ID;
* customer name;
* email and phone number;
* address, city, country, and region;
* postal code;
* registration date;
* total number of orders;
* customer lifetime value;
* most recent order date;
* customer segment.

The dataset includes two customer classifications:

* `Premium`
* `Standard`

## Repository Structure

```text
postgresql-customer-segmentation-analysis/
│
├── README.md
├── .gitignore
│
├── sql/
│   ├── 01_schema_setup.sql
│   ├── 02_data_load.sql
│   ├── 03_regional_segmentation.sql
│   ├── 04_validation_queries.sql
│   └── 05_customer_analysis.sql
│
├── docs/
│   └── project_context.md
│
├── data/
│   └── README.md
│
└── results/
    ├── regional_customer_summary.csv
    ├── customer_segment_distribution.csv
    ├── segment_distribution_by_region.csv
    ├── top_customers_by_lifetime_value.csv
    ├── customer_value_per_order.csv
    ├── customer_activity_ranking.csv
    └── registration_year_profile.csv
```

## SQL Scripts

### `01_schema_setup.sql`

Creates the `customer_segmentation` schema and the master `customers` table.

The script defines the customer attributes, data types, and primary key.

### `02_data_load.sql`

Loads the 40 customer records into the master table.

The data-loading script was reconstructed from the original PostgreSQL backup to preserve the existing dataset.

### `03_regional_segmentation.sql`

Creates five regional customer tables by filtering the master dataset:

```sql
SELECT *
FROM customer_segmentation.customers
WHERE region = 'North America';
```

The same segmentation approach is applied to Europe, Asia, Africa, and South America.

Primary keys are added to the reconstructed regional tables to preserve customer ID uniqueness.

### `04_validation_queries.sql`

Validates the accuracy of the regional segmentation.

The checks include:

* row counts for all tables;
* intended region verification;
* duplicate customer IDs across regional tables;
* customers missing from regional tables;
* regional customers absent from the master table;
* full 14-column comparisons in both directions.

### `05_customer_analysis.sql`

Contains business-oriented customer analysis, including:

* regional performance summaries;
* customer segment comparisons;
* segment distribution by region;
* top customers by lifetime value;
* average customer value per order;
* customer activity ranking;
* registration-year profiling.

## Validation Results

The regional segmentation passed all major validation checks.

### Duplicate customer IDs

No customer IDs appeared in more than one regional table.

```text
Result: 0 duplicate IDs
```

### Customers missing from regional tables

Every customer in the master table appeared in one regional table.

```text
Result: 0 missing customers
```

### Extra regional customers

No regional records existed outside the master customer table.

```text
Result: 0 extra customers
```

### Full row comparison

All 14 columns were compared between the master dataset and the combined regional tables.

The comparison was performed in both directions using PostgreSQL `EXCEPT`.

```text
Master table minus regional tables: 0 rows
Regional tables minus master table: 0 rows
```

These results confirm that the five regional tables form a complete and mutually exclusive horizontal segmentation of the master dataset.

## Key Findings

### Regional performance

North America generated the highest total customer lifetime value:

```text
Customers: 10
Total orders: 108
Total lifetime value: $12,259.40
Average lifetime value: $1,225.94
```

Europe followed closely with a total lifetime value of `$12,064.40`.

Asia generated a total lifetime value of `$11,629.95`.

South America performed strongly relative to its smaller customer count, with an average customer lifetime value of approximately `$1,199.48`.

Africa had the lowest total and average customer lifetime value in the dataset.

### Customer segment performance

The dataset contains:

```text
Premium customers: 20
Standard customers: 20
```

Despite the even distribution, Premium customers generated substantially more value.

| Customer Segment | Average Orders | Average Lifetime Value | Total Lifetime Value |
| ---------------- | -------------: | ---------------------: | -------------------: |
| Premium          |          14.05 |              $1,671.21 |           $33,424.25 |
| Standard         |           6.25 |                $654.47 |           $13,089.30 |

Premium customers contributed approximately 72% of the total customer lifetime value.

### Top customer

The highest-value customer in the dataset was:

```text
Customer: Robert Wilson
Region: North America
Orders: 20
Lifetime value: $2,340.00
Segment: Premium
```

All ten customers with the highest lifetime value were classified as Premium.

### Customer value per order

The customer-value-per-order calculation helps distinguish high-frequency customers from customers whose individual orders generate more value.

Michael Brown had the highest average value per order at approximately:

```text
$125.05 per order
```

## SQL Concepts Demonstrated

This project demonstrates practical use of:

* PostgreSQL schemas;
* `CREATE TABLE`;
* primary keys;
* `CREATE TABLE AS`;
* `SELECT`;
* `WHERE`;
* `GROUP BY`;
* `ORDER BY`;
* `COUNT`;
* `SUM`;
* `AVG`;
* `ROUND`;
* `NULLIF`;
* `UNION ALL`;
* common table expressions;
* `LEFT JOIN`;
* `EXCEPT`;
* aggregate analysis;
* horizontal data segmentation;
* data-integrity validation.

## Running the Project

Run the scripts in the following order:

```text
01_schema_setup.sql
02_data_load.sql
03_regional_segmentation.sql
04_validation_queries.sql
05_customer_analysis.sql
```

The scripts are intended for PostgreSQL.

They may be executed using:

* pgAdmin 4;
* PostgreSQL `psql`;
* another PostgreSQL-compatible SQL client.

Before running the setup script, review the following statement:

```sql
DROP SCHEMA IF EXISTS customer_segmentation CASCADE;
```

This statement removes an existing schema with the same name before rebuilding the project.

Use a separate test database when preserving an existing version of the schema is important.

## Tools Used

* PostgreSQL
* pgAdmin 4
* SQL
* Git
* GitHub
* Visual Studio Code

## Project Background

This project was reconstructed and reorganized from database-management coursework.

The original database tables were renamed and organized into a professional PostgreSQL schema. The segmentation logic, validation checks, and analytical queries were then documented and structured as a reproducible SQL portfolio project.

Homework-based naming and organization were removed so the repository could communicate the database concepts and analytical purpose clearly.

## Current Status

The existing database structure, regional data, validation checks, and analytical queries were reviewed successfully.

The validation and analysis queries were tested against the existing PostgreSQL schema.

The repository setup scripts were reconstructed from the PostgreSQL backup and prepared to rebuild the project from the master dataset.

A complete end-to-end rebuild in a separate test database may be performed as a final verification step.

## Author

**Muhammad Abdullah Zahid**

Master’s in Data Science
Pace University, New York
