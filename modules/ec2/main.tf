# modules/ec2/main.tf

provider "aws" {
  region = "us-east-1"
}

resource "aws_instance" "ec2" {
  ami                         = var.ami_id
  instance_type               = var.instance_type
  subnet_id                   = var.subnet_id
  vpc_security_group_ids      = var.vpc_security_group_ids
  associate_public_ip_address = true

  #Usando key-pair depois de criada a instancia
  key_name                    = var.key_name

  user_data = <<-EOT
              #!/bin/bash
              sudo yum update -y
              sudo yum install -y python3 python3-pip git ansible
              sudo pip3 install gunicorn

              # URL do github onde se encontra o playbook para instalação da aplicação
              git clone https://github.com/lilianeangelo/ansible-lab.git /tmp/ansible-playbook

              cd /tmp/ansible-playbook
              sudo ansible-playbook -i "localhost," --connection=local playbook.yaml -e "app_version=main"
              EOT

  tags = {
    Name        = "${var.environment}-ec2-instance"
    Environment = var.environment
  }

}