
terraform {
  backend "s3" {
    bucket = "terraform-444"
    key    = "eip.tfstate"
    region = "us-east-1"
  }
}