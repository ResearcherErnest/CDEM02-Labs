module "data_lake" {
  source         = "../modules/s3-datalake-reference"
  aws_account_id = var.aws_account_id
}

module "iam" {
  source                   = "../modules/iam"
  project_name             = var.project_name
  data_lake_bucket_arn     = module.data_lake.bucket_arn
  create_glue_crawler_role = false
  create_datasync_role     = true
}

resource "aws_cloudwatch_log_group" "datasync" {
  name              = "/aws/datasync/${var.project_name}/lab-2-2"
  retention_in_days = 7
}

resource "aws_datasync_location_s3" "source_raw" {
  s3_bucket_arn = module.data_lake.bucket_arn
  subdirectory  = "/raw"

  s3_config {
    bucket_access_role_arn = module.iam.datasync_s3_role_arn
  }

  tags = {
    Name = "onprem-s3-raw-location"
  }
}

resource "aws_datasync_location_s3" "destination_processed" {
  s3_bucket_arn = module.data_lake.bucket_arn
  subdirectory  = "/processed"

  s3_config {
    bucket_access_role_arn = module.iam.datasync_s3_role_arn
  }

  tags = {
    Name = "aws-s3-processed-location"
  }
}

resource "aws_datasync_task" "raw_to_processed" {
  name                     = "raw-to-processed-sync"
  source_location_arn      = aws_datasync_location_s3.source_raw.arn
  destination_location_arn = aws_datasync_location_s3.destination_processed.arn
  cloudwatch_log_group_arn = aws_cloudwatch_log_group.datasync.arn

  options {
    verify_mode            = "ONLY_FILES_TRANSFERRED"
    overwrite_mode         = "ALWAYS"
    atime                  = "BEST_EFFORT"
    mtime                  = "PRESERVE"
    uid                    = "NONE"
    gid                    = "NONE"
    preserve_deleted_files = "REMOVE"
    posix_permissions      = "NONE"
    bytes_per_second       = -1
    task_queueing          = "ENABLED"
    log_level              = "BASIC"
    transfer_mode          = "CHANGED"
  }

  schedule {
    schedule_expression = "cron(0 3 * * ? *)"
  }
}

resource "aws_sns_topic" "datasync_notifications" {
  name = "datasync-notifications"
}

resource "aws_cloudwatch_metric_alarm" "datasync_failed_executions" {
  alarm_name          = "${var.project_name}-datasync-task-executions-failed"
  alarm_description   = "Alert when the Lab 2.2 DataSync task has one or more failed executions."
  namespace           = "AWS/DataSync"
  metric_name         = "TaskExecutionsFailed"
  statistic           = "Sum"
  period              = 3600
  evaluation_periods  = 1
  threshold           = 1
  comparison_operator = "GreaterThanOrEqualToThreshold"
  alarm_actions       = [aws_sns_topic.datasync_notifications.arn]

  dimensions = {
    TaskId = aws_datasync_task.raw_to_processed.id
  }
}
