output "kinesis_stream_name" {
  description = "Kinesis stream used by producer and consumer scripts."
  value       = aws_kinesis_stream.user_events.name
}

output "kinesis_stream_arn" {
  description = "Kinesis stream ARN."
  value       = aws_kinesis_stream.user_events.arn
}

output "firehose_delivery_stream_name" {
  description = "Firehose delivery stream that archives events to S3."
  value       = aws_kinesis_firehose_delivery_stream.user_events_to_s3.name
}

output "s3_streaming_prefix" {
  description = "S3 prefix where Firehose writes compressed JSON records."
  value       = "s3://${module.data_lake.bucket_name}/streaming-data/"
}

output "cloudwatch_dashboard_name" {
  description = "CloudWatch dashboard for stream monitoring."
  value       = aws_cloudwatch_dashboard.kinesis_monitoring.dashboard_name
}
