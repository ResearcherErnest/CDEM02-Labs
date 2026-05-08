output "bucket_name" {
  description = "Existing CDEM data lake bucket name."
  value       = local.bucket_name
}

output "bucket_arn" {
  description = "Existing CDEM data lake bucket ARN."
  value       = "arn:aws:s3:::${local.bucket_name}"
}

output "logs_bucket_name" {
  description = "Existing CDEM data lake logs bucket name."
  value       = local.logs_bucket_name
}

output "logs_bucket_arn" {
  description = "Existing CDEM data lake logs bucket ARN."
  value       = "arn:aws:s3:::${local.logs_bucket_name}"
}
