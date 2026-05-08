variable "project_name" {
  type        = string
  description = "Project prefix for security group resources."
}

variable "vpc_id" {
  type        = string
  description = "VPC ID for the optional lab security group."
}
