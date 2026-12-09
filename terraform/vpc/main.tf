resource "aws_vpc" "myvpc" {
  cidr_block = var.vpc-cidr
  tags = {
    Name = "${var.project}-vpc"
  }
}
resource "aws_subnet" "public_subnet" {
  vpc_id            = aws_vpc.myvpc.id
  cidr_block        = var.public-subnet-cidr
  availability_zone = var.availability_zones
  map_public_ip_on_launch = var.map_public_ip_on_launch
    tags = {
        Name = "${var.project}-PublicSubnet"
    }
}
resource "aws_subnet" "private_subnet" {
  vpc_id            = aws_vpc.myvpc.id
  cidr_block        = var.private-subnet-cidr
  
  tags = {
    Name = "${var.project}-PrivateSubnet"
  }
}
resource "aws_internet_gateway" "myigw" {
  vpc_id = aws_vpc.myvpc.id
  tags = {
    Name = "${var.project}-InternetGateway"
  }
}
resource "aws_default_route_table" "mydefault_route_table" {
  default_route_table_id = aws_vpc.myvpc.default_route_table_id

  route = {
    cidr_block = var.route-cidr
    gateway_id = aws_internet_gateway.myigw.id
  }

  tags = {
    Name = "${var.project}-DefaultRouteTable"
  }
}
resource "aws_route_table_association" "public_subnet_association" {
  subnet_id      = aws_subnet.public_subnet.id
  route_table_id = aws_default_route_table.mydefault_route_table.id
}
