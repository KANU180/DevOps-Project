terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 4.0"
    }
  }
}

# Configure the AWS Provider
provider "aws" {
  region     = "ap-south-1"
  allowed_account_ids   = ["123456"]
  access_key = "XXXX"
  secret_key = "YYYY"
}