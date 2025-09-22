# variables.tf

variable "environment" {
  description = "Ambiente de Implantação (dev/prod)"
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block para a VPC"
  type        = string
}

variable "subnet_cidr" {
  description = "CIDR block para a sub-rede pública"
  type        = string
}

variable "ami_id" {
  description = "ID da AMI para instância EC2"
  type        = string
}

variable "instance_type" {
  description = "Tipo de Instancia EC2"
  type        = string
}