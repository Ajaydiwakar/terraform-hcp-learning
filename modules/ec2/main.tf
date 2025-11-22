
# terraform {
#   required_providers {
#     aws = {
#       source = "hashicorp/aws"
#       version = ">= 5.0.0, <= 6.4.0"
#     }
#   }
# }

  provider "aws" {
    region = var.region
    
  }

resource "aws_instance" "ec2" {
    ami = var.ami
    instance_type = var.instance_type
    tags = {
    Name = var.instance_name
  }
}

output "instance_id" {
  value = aws_instance.ec2.id

}