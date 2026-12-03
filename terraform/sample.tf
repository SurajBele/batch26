provider "aws" {
  region = "ap-south-1"
}
resource "aws_instance" "myec2" {
   ami = "ami-0fc046003f946a104"
   instance_type = "t3.micro"
   key_name = "suraj-key" 
   vpc_security_group_ids = ["sg-000839b9430f986c8"]
   tags = {
     Name = "myec2instance"
     name = "suraj"
     department = "IT"
     project = "mars"
   }
}


