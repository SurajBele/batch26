resource "aws_vpc" "myvpc" {
  cidr_block = var.vpc-cidr
  tags = {
    Name = "Myvpc"
  }
}
resource "aws_subnet" "public_subnet" {
  vpc_id            = aws_vpc.myvpc.id
  cidr_block        = var.public-subnet-cidr
  availability_zone = var.availability_zones[0]
  map_public_ip_on_launch = true
    tags = {
        Name = "${var.project}-PublicSubnet"
    }
}
resource "aws_subnet" "private_subnet" {
  vpc_id            = aws_vpc.myvpc.id
  cidr_block        = var.private-subnet-cidr
  availability_zone = var.availability_zones[1]
  
  tags = {
    Name = "${var.project}-PrivateSubnet"
  }
}
resource "aws_internet_gateway" "myigw" {
  vpc_id = aws_vpc.myvpc.id
  tags = {
    Name = "MyInternetGateway"
  }
}
# resource "aws_route_table" "myroute" {
#   vpc_id = aws_vpc.myvpc.id
#   route {
#     cidr_block = "0.0.0.0/0"
#     gateway_id = aws_internet_gateway.myigw.id
#   }
# }
resource "aws_default_route_table" "mydefault_route_table" {
  default_route_table_id = aws_vpc.myvpc.default_route_table_id

  route = {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.myigw.id
  }

  tags = {
    Name = "myvpc-default-route-table"
  }
}
resource "aws_route_table_association" "public_subnet_association" {
  subnet_id      = aws_subnet.public_subnet.id
  route_table_id = aws_default_route_table.mydefault_route_table.id
}

resource "aws_instance" "myec2" {
  ami                    = var.ami
  instance_type          = var.type
  key_name               = var.key_name
  vpc_security_group_ids = var.vpc_security_group_ids
  tags                   = var.tags
  subnet_id              = aws_subnet.public_subnet.id
}