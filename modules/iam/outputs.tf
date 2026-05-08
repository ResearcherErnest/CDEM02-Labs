output "glue_crawler_role_arn" {
  description = "IAM role ARN used by Glue crawlers."
  value       = try(aws_iam_role.glue_crawler[0].arn, null)
}

output "datasync_s3_role_arn" {
  description = "IAM role ARN used by DataSync S3 locations."
  value       = try(aws_iam_role.datasync_s3[0].arn, null)
}
