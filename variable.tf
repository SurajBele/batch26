variable "vpc-cidr" {
  default     = "10.0.0.0/16"
  description = "The CIDR block for the VPC"
}
variable "public-subnet-cidr" {
  default     = "10.0.1.0/24"
  description = "The CIDR block for the public subnet"
}
variable "private-subnet-cidr" {
  default     = "10.0.2.0/24"
  description = "The CIDR block for the private subnet"
}
variable "availability_zones" {
  default     = ["ap-south-1a", "ap-south-1b"]
  description = "The availability zones for the subnets"
}
variable "project" {
  default     = "myproject"
  description = "The name of the project"
}
variable "map_public_ip_on_launch" {
  default     = true
  description = "Whether to assign a public IP address to instances launched in the public subnet"
}
variable "route-cidr" {
  default     = "0.0.0.0/0"
  description = "The CIDR block for the route"
}
variable "ami" {
  default     = "ami-0c02fb55956c7d316"
  description = "The AMI ID for the EC2 instance"
}
variable "type" {
  default     = "t2.micro"
  description = "The instance type for the EC2 instance"
}

