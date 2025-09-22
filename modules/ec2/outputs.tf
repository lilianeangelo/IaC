# modules/ec2/outputs.tf

output "instance_ip" {
  description = "IP Público da Instancia EC2"
  value       = aws_instance.ec2.public_ip
}

output "instance_id" {
  description = "The ID of the EC2 instance."
  value       = aws_instance.ec2.id
}