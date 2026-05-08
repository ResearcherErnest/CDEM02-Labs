# Lab 2.1: Glue Data Crawler and Catalog Setup

## Objectives

- Understand why data catalogs reduce manual discovery work.
- Create `raw_data` and `processed_data` Glue databases.
- Create `raw_data_crawler` for the data lake `raw/` zone.
- Query crawler-created tables with Athena.
- Document catalog metadata and crawler results.

## Resources Created

- Glue database: `raw_data`
- Glue database: `processed_data`
- Glue crawler: `raw_data_crawler`
- Athena workgroup: `<project_name>-lab-2-1`
- Athena named queries for `test_customers` and `test_orders`

## Run

```bash
cd lab-2.1-glue-crawler
terraform init
terraform apply -var-file="../terraform.tfvars"
```

Upload `sample-data/test_orders.csv` to:

```text
s3://data-lake-prod-<aws_account_id>/raw/test_orders.csv
```

Run `raw_data_crawler` manually for the first test, then leave the daily `02:00 UTC` schedule enabled.

## Validate

- `raw_data` database exists.
- `processed_data` database exists.
- `raw_data_crawler` is scheduled for daily `02:00 UTC`.
- Crawler completes successfully.
- `test_customers` table exists with expected customer columns.
- `test_orders` table exists with `order_id`, `customer_id`, `order_date`, `total_amount`, and `status`.
- Athena can run the queries in `sql/sample_queries.sql`.

## Teardown

```bash
terraform destroy -var-file="../terraform.tfvars"
```
