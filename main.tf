# main.tf


# Módulo para criar a VPC
module "network" {
  source = "./modules/network"

  environment = var.environment
  vpc_cidr    = var.vpc_cidr
  subnet_cidr = var.subnet_cidr
}

# Módulo para criar a instância EC2
module "ec2" {
  source = "./modules/ec2"

  environment           = var.environment
  ami_id                = var.ami_id
  instance_type         = var.instance_type
  subnet_id             = module.network.subnet_id
  vpc_security_group_ids = [module.network.security_group_id]
  key_name              = aws_key_pair.deployer.key_name
}

# Geração da chave SSH
resource "tls_private_key" "ssh_key" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "aws_key_pair" "deployer" {
  key_name   = "terraform-key"
  public_key = tls_private_key.ssh_key.public_key_openssh
}

# Salvamento da chave privada localmente
resource "local_file" "private_key" {
  content          = tls_private_key.ssh_key.private_key_pem
  filename         = "${path.module}/terraform-key.pem"
  file_permission  = "0400"
}