provider "aws" {
    region = "us-east-1"
  
}

import {
    to = aws_security_group.mysg
    id = "sg-07c4fe03127996086"
}