locals {
  bucket_name      = "data-lake-prod-${var.aws_account_id}"
  logs_bucket_name = "data-lake-prod-logs-${var.aws_account_id}"
}
