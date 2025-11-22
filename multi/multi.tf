provider "aws" {
    region = "us-east-1"
}

provider "aws" {
    alias = "mumbai"
    region = "ap-south-1"
}


resource "aws_security_group" "usa1" {
  name        = var.username
  description = "Allow TLS inbound traffic and all outbound traffic"
  }


resource "aws_security_group" "usa2" {
  provider = aws.mumbai
  name        = var.password
  description = "Allow TLS inbound traffic and all outbound traffic"
  }


resource "local_sensitive_file" "usa1" {
    content = "admin@123"
    filename = "password.txt"

  }

output "passwd" {
    value = local_sensitive_file.usa1.content
    sensitive = true
}