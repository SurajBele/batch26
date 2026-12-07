terraform {
  backend "s3" {
    bucket = "spider-state-123"
    key    = "terraform.tfstate"
    region = "ap-south-1"
  }
}
