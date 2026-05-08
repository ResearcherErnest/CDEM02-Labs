variable "project_name" {
  type        = string
  description = "Project prefix for VPC resources."
}

variable "vpc_cidr" {
  type        = string
  description = "CIDR block for the optional lab VPC."
  default     = "10.20.0.0/16"
}
