# versions.tf

terraform {
  required_version = ">= 1.0"
  
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  # Configuração de um backend para estado remoto
  # backend "s3" {
  #   bucket         = "bucket-tfstate-liliane"
  #   key            = "ec2-instance/terraform.tfstate"
  #   region         = "us-east-1"
  #   dynamodb_table = "terraform-state-lock"
  # }
}