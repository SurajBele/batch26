terraform {
  backend "s3" {
    bucket         = "spider-state-123"
    key            = "terraform.tfstate"
    region         = "ap-south-1"
    dynamodb_table = "terraform-state-lock"
    encrypt        = true
  }
}
module "myvpc" {
  source                  = "/terraform/vpc"
  vpc-cidr                = var.vpc-cidr
  public-subnet-cidr      = var.public-subnet-cidr
  private-subnet-cidr     = var.private-subnet-cidr
  availability_zones      = var.availability_zones
  project                 = var.project
  map_public_ip_on_launch = var.map_public_ip_on_launch
  route-cidr              = var.route-cidr
}
module "myec2" {
  source                 = "/terraform/instance"
  type                   = var.type
  region                 = "ap-south-1"
  key_name               = "mykey"
  ami                    = var.ami
  vpc_security_group_ids = ["sg-0e3f5b6e8f8f8f8f8"]
  vpc_id                 = module.myvpc.vpc_id
  subnet_id              = module.myvpc.public_subnet_id
  tags = {
    Name = "MyEC2Instance"
  }
}

module "ec2_instance" {
  source = "terraform-aws-modules/ec2-instance/aws"

  name = "single-instance"

  instance_type = "t3.micro"
  key_name      = "user1"
  monitoring    = true
  subnet_id     = "subnet-eddcdzz4"

  tags = {
    Terraform   = "true"
    Environment = "dev"
  }
}
