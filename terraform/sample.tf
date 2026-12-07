resource "aws_instance" "myec2" {
  count                  = 2
  ami                    = var.ami
  instance_type          = var.type
  key_name               = var.key_name
  vpc_security_group_ids = var.vpc_security_group_ids
  tags                   = var.tags
  availability_zone       = local.availability_zones
}

resource "aws_instance" "myec2-2" {
  ami                    = var.ami2
  instance_type          = var.type
  key_name               = var.key_name
  vpc_security_group_ids = var.vpc_security_group_ids
  tags                   = var.tags
}

resource "aws_instance" "myec2-3" {
  ami                    = data.aws_ami.myami.id
  instance_type          = var.type
  key_name               = var.key_name
  vpc_security_group_ids = aws_security_group.mysg.id
  tags                   = var.tags
  depends_on             = [aws_security_group.mysg]
}

resource "aws_security_group" "mysg" {
  vpc_id = "vpc-0f9e8b3c4d5e6f7g8" # Replace with your VPC ID
  name        = "my-security-group"
  description = "My security group"
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}


data "aws_ami" "myami" {
  most_recent = true
  owners      = ["self"]
  filter {
    name   = "name"
    values = ["spiderman-*"]
  }
}
data "aws_security_group" "mysecuritygroup" {
  filter {
    name   = "group-name"
    values = ["my-security-group"]
  }
}
