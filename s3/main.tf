provider "aws" {
  region = var.aws_default_region
}

terraform {
  required_providers {
    aws = ">= 3.0"
  }
}
