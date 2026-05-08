output "lab_compute_security_group_id" {
  description = "Optional compute security group ID."
  value       = aws_security_group.lab_compute.id
}
