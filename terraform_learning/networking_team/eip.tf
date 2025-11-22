
resource "aws_eip" "eip" {
  domain = "vpc"  
}

output "eip_addr" {
    value = aws_eip.eip.public_ip
}
