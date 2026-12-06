resource "aws_security_group" "main" {
  name        = "${var.project_name}-sg"
  description = "Lab 5 - Terraform ile yaradilmis Security Group"
  vpc_id      = aws_vpc.main.id

  ingress {
    description = "SSH yalniz VPC daxilinden"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.vpc_cidr]
  }

  ingress {
    description = "HTTPS yalniz VPC daxilinden"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = [var.vpc_cidr]
  }

  egress {
    description = "Butun geden trafik"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name  = "${var.project_name}-sg"
    Owner = var.owner
  }
}
