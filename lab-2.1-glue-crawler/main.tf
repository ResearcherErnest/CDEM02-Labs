module "data_lake" {
  source         = "../modules/s3-datalake-reference"
  aws_account_id = var.aws_account_id
}

module "iam" {
  source                   = "../modules/iam"
  project_name             = var.project_name
  data_lake_bucket_arn     = module.data_lake.bucket_arn
  create_glue_crawler_role = true
  create_datasync_role     = false
}

resource "aws_glue_catalog_database" "raw_data" {
  name        = "raw_data"
  description = "Raw source-system data cataloged from the data lake raw zone."
}

resource "aws_glue_catalog_database" "processed_data" {
  name        = "processed_data"
  description = "Processed and validated data catalog database for downstream analytics."
}

resource "aws_glue_crawler" "raw_data" {
  name          = "raw_data_crawler"
  database_name = aws_glue_catalog_database.raw_data.name
  role          = module.iam.glue_crawler_role_arn
  description   = "Discovers CSV schemas from the data lake raw zone."
  schedule      = "cron(0 2 * * ? *)"

  s3_target {
    path = "s3://${module.data_lake.bucket_name}/raw/"
  }

  schema_change_policy {
    update_behavior = "UPDATE_IN_DATABASE"
    delete_behavior = "LOG"
  }

  recrawl_policy {
    recrawl_behavior = "CRAWL_EVERYTHING"
  }

  configuration = jsonencode({
    Version = 1.0
    CrawlerOutput = {
      Partitions = {
        AddOrUpdateBehavior = "InheritFromTable"
      }
    }
  })
}

resource "aws_athena_workgroup" "lab" {
  name        = "${var.project_name}-lab-2-1"
  description = "Athena workgroup for Lab 2.1 catalog validation queries."
  state       = "ENABLED"

  configuration {
    enforce_workgroup_configuration    = true
    publish_cloudwatch_metrics_enabled = true
    bytes_scanned_cutoff_per_query     = 1073741824

    result_configuration {
      output_location = "s3://${module.data_lake.logs_bucket_name}/athena-results/lab-2.1/"

      encryption_configuration {
        encryption_option = "SSE_S3"
      }
    }
  }
}

resource "aws_athena_named_query" "customers_preview" {
  name        = "lab-2-1-test-customers-preview"
  description = "Verify the test_customers table discovered by raw_data_crawler."
  database    = aws_glue_catalog_database.raw_data.name
  workgroup   = aws_athena_workgroup.lab.name
  query       = "SELECT * FROM raw_data.test_customers LIMIT 5;"
}

resource "aws_athena_named_query" "orders_by_date" {
  name        = "lab-2-1-test-orders-by-date"
  description = "Verify the test_orders table discovered after adding the orders CSV."
  database    = aws_glue_catalog_database.raw_data.name
  workgroup   = aws_athena_workgroup.lab.name
  query       = "SELECT order_id, customer_id, order_date, total_amount, status FROM raw_data.test_orders ORDER BY order_date DESC LIMIT 5;"
}
