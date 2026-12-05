terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.66.0"
    }
  }
  backend "s3" {
    bucket       = "terraform-roboshop-remote-state-26-11"
    key          = "roboshop-databases"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}

# Configure the AWS Provider
provider "aws" {
  region = "us-east-1"
  #  access_key = "your-access-key-id"
  #  secret_key = "your-secret-access-key"
}