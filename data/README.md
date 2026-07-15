# Data Documentation

## Dataset Overview

This project uses a small educational customer dataset containing 40 records.

The master dataset is stored in the PostgreSQL table:

```text
customer_segmentation.customers
```

The same customer records are divided into five regional tables:

```text
customer_segmentation.customers_na
customer_segmentation.customers_eu
customer_segmentation.customers_asia
customer_segmentation.customers_africa
customer_segmentation.customers_sa
```

## Regional Distribution

| Region        | Records |
| ------------- | ------: |
| North America |      10 |
| Europe        |      10 |
| Asia          |      10 |
| Africa        |       5 |
| South America |       5 |
| **Total**     |  **40** |

The regional tables form a complete and mutually exclusive segmentation of the master customer dataset.

## Data Fields

Each customer record contains the following attributes:

| Column              | Description                                       |
| ------------------- | ------------------------------------------------- |
| `customer_id`       | Unique customer identifier                        |
| `customer_name`     | Customer name                                     |
| `email`             | Customer email address                            |
| `phone`             | Customer phone number                             |
| `address`           | Street address                                    |
| `city`              | Customer city                                     |
| `country`           | Customer country                                  |
| `region`            | Geographic region                                 |
| `postal_code`       | Postal or ZIP code                                |
| `registration_date` | Date the customer registered                      |
| `total_orders`      | Total number of customer orders                   |
| `lifetime_value`    | Total customer lifetime value                     |
| `last_order_date`   | Date of the customer’s most recent recorded order |
| `customer_segment`  | Customer classification: Premium or Standard      |

## Data Source

The dataset originated from database management systems coursework.

The original PostgreSQL tables were reorganized into the professional schema:

```text
customer_segmentation
```

A plain PostgreSQL backup was created to preserve the original table definitions and data.

The clean repository scripts were reconstructed from that backup and from direct inspection of the existing database.

## Data Loading

The master customer data is loaded by:

```text
sql/02_data_load.sql
```

The regional tables are then generated from the master table by:

```text
sql/03_regional_segmentation.sql
```

The regional records are not maintained as separate source datasets. They are derived from the master table using regional filters.

For example:

```sql
SELECT *
FROM customer_segmentation.customers
WHERE region = 'North America';
```

## Validation

The regional datasets were validated using:

* row-count comparisons;
* duplicate customer ID checks;
* missing-customer checks;
* extra-customer checks;
* complete 14-column comparisons using `EXCEPT`.

All validation checks passed.

## Raw Backup

The original PostgreSQL backup is retained locally for recovery and reference.

It is not required for reproducing the repository because the schema, data, segmentation, validation, and analysis logic are already included in the SQL scripts.

For this reason, the raw backup may be excluded from GitHub.

## Privacy and Usage

This is an educational dataset intended for SQL practice and portfolio demonstration.

It should not be interpreted as production customer data.

The records are used only to demonstrate:

* PostgreSQL table design;
* regional segmentation;
* data validation;
* customer-value analysis;
* reproducible SQL project structure.
