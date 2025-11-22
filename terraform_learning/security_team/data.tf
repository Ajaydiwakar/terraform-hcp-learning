data "terraform_remote_state" "vpc" {
  backend = "s3"

  config = {
    bucket = "terraform-444"
    key    = "eip.tfstate"
    region = "us-east-1"
    }
  }