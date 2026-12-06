output "vpc_id" {
  description = "Yaradilmis VPC-nin ID-si"
  value       = aws_vpc.main.id
}
 
output "subnet_id" {
  description = "Yaradilmis Subnet-in ID-si"
  value       = aws_subnet.main.id
}
 
output "security_group_id" {
  description = "Yaradilmis Security Group-un ID-si"
  value       = aws_security_group.main.id
}
