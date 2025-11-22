
terraform {
  backend "s3" {
    bucket = "terraform-444"
    key    = "dev.tfstate"
    region = "us-east-1"
    use_lockfile = true
  }
}