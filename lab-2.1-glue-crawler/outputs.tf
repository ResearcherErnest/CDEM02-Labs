output "raw_database_name" {
  description = "Glue database for raw source-system data."
  value       = aws_glue_catalog_database.raw_data.name
}

output "processed_database_name" {
  description = "Glue database for processed data."
  value       = aws_glue_catalog_database.processed_data.name
}

output "crawler_name" {
  description = "Glue crawler name."
  value       = aws_glue_crawler.raw_data.name
}

output "crawler_s3_target" {
  description = "S3 path crawled by raw_data_crawler."
  value       = "s3://${module.data_lake.bucket_name}/raw/"
}

output "athena_workgroup_name" {
  description = "Athena workgroup for validation queries."
  value       = aws_athena_workgroup.lab.name
}
