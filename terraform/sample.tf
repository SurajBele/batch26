terraform {
  backend "s3" {
    bucket = "spider-state-123"
    key    = "terraform.tfstate"
    region = "ap-south-1"
  }
}

provider "aws" {
  region = var.region
}
resource "aws_instance" "myec2" {
  ami                    = var.ami
  instance_type          = var.type
  key_name               = var.key_name
  vpc_security_group_ids = var.vpc_security_group_ids
  tags                   = var.tags
}

output "instance_id" {
  value       = aws_instance.myec2.id
  description = "The ID of the created EC2 instance"
}
output "instance_public_ip" {
  value       = aws_instance.myec2.public_ip
  description = "The public IP address of the created EC2 instance"
}

variable "type" {
  type        = string
  description = "Type of instance to be created"
  default     = "t3.micro"
}
variable "region" {
  type        = string
  description = "Region where the instance will be created"
  default     = "ap-south-1"
}
variable "key_name" {
  type        = string
  description = "Name of the key pair to be used for the instance"
  default     = "suraj-key"
}
variable "ami" {
  type        = string
  description = "AMI ID to be used for the instance"
  default     = "ami-0fc046003f946a104"
}
variable "vpc_security_group_ids" {
  type        = list(string)
  description = "List of security group IDs to associate with the instance"
  default     = ["sg-000839b9430f986c8"]
}
variable "tags" {
  type        = map(string)
  description = "Tags to be applied to the instance"
  default = {
    Name       = "myec2instance"
    name       = "suraj"
    department = "IT"
    project    = "mars"
  }
}

