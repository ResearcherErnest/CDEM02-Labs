variable "project_name" {
  type        = string
  description = "Project prefix for IAM role names."
}

variable "data_lake_bucket_arn" {
  type        = string
  description = "ARN of the existing data lake bucket."
}

variable "create_glue_crawler_role" {
  type        = bool
  description = "Whether to create the Glue crawler service role."
  default     = true
}

variable "create_datasync_role" {
  type        = bool
  description = "Whether to create the DataSync S3 access role."
  default     = true
}
