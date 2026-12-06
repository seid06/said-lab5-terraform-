variable "aws_region" {
  description = "AWS regionu"
  type        = string
  default     = "eu-north-1"
}
 
variable "project_name" {
  description = "Resurs adlarinin prefiksi"
  type        = string
  default     = "said-lab5"
}
 
variable "owner" {
  description = "Resurslarin sahibi"
  type        = string
  default     = "Seid Cabbarov"
}
 
variable "vpc_cidr" {
  description = "VPC ucun CIDR blok"
  type        = string
  default     = "10.0.0.0/16"
}
 
variable "subnet_cidr" {
  description = "Subnet ucun CIDR blok"
  type        = string
  default     = "10.0.1.0/24"
}
