# modules/network/outputs.tf

output "subnet_id" {
  description = "ID da sub-rede pública"
  value       = aws_subnet.public.id
}

output "security_group_id" {
  description = "ID do web security group"
  value       = aws_security_group.web_sg.id
}