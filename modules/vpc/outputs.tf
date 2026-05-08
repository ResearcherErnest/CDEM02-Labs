output "vpc_id" {
  description = "Optional lab VPC ID."
  value       = aws_vpc.this.id
}
