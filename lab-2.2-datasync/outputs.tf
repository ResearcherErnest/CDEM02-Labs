output "source_location_name" {
  description = "Derived source location name from the PDF workflow."
  value       = "onprem-s3-raw-location"
}

output "destination_location_name" {
  description = "Derived destination location name from the PDF workflow."
  value       = "aws-s3-processed-location"
}

output "datasync_task_name" {
  description = "DataSync task name."
  value       = aws_datasync_task.raw_to_processed.name
}

output "datasync_task_arn" {
  description = "DataSync task ARN."
  value       = aws_datasync_task.raw_to_processed.arn
}

output "notification_topic_arn" {
  description = "SNS topic for DataSync failure notifications."
  value       = aws_sns_topic.datasync_notifications.arn
}
