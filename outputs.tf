# outputs.tf

output "ec2_public_ip" {
  description = "Endereço do IP Público para Instancia EC2"
  value       = module.ec2.instance_ip
}

output "ec2_instance_id" {
  description = "The ID of the created EC2 instance."
  value       = module.ec2.instance_id
}