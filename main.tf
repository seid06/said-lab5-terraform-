terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}
 
provider "aws" {
  region = var.aws_region
}
 
resource "aws_vpc" "main" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true
 
  tags = {
    Name  = "${var.project_name}-vpc"
    Owner = var.owner
  }
}
 
resource "aws_subnet" "main" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = var.subnet_cidr
  availability_zone       = "${var.aws_region}a"
  map_public_ip_on_launch = false
 
  tags = {
    Name  = "${var.project_name}-subnet"
    Owner = var.owner
  }
}
 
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

  ingress {
    description = "HTTPS yalniz VPC daxilinden"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = [var.vpc_cidr]
  }
