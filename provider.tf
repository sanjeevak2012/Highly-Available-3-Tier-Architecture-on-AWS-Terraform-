terraform {
  required_version = ">= 1.3"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  backend "s3" {
  bucket         = "ha-3tier-tf-state-fbafade9"
  key            = "ha-3tier/terraform.tfstate"
  region         = "ap-south-1"
  dynamodb_table = "ha-3tier-lock"
  encrypt        = true
}
}


provider "aws" {
  region = var.region
}