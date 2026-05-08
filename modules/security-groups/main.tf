resource "aws_security_group" "lab_compute" {
  name        = "${var.project_name}-cdem02-compute"
  description = "Optional compute security group for CDEM02 extensions"
  vpc_id      = var.vpc_id

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
