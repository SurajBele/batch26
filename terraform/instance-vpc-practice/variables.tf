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

variable "ami2" {
  type        = string
  description = "AMI ID to be used for the instance"
  default     = "ami-dfgarysthzfbaset"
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