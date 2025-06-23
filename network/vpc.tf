terraform {
  backend "s3" {
    bucket = "alpacked-idp-backend-viacheslav-horbachov"
    key    = "us-east-1/vpc/terraform.tfstate"
    region = "us-east-1"
  }
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.79.0"
    }
  }
  required_version = ">= 1.0.2"
}

provider "aws" {
  region = var.region
}

module "vpc" {
  for_each = var.vpc

  source                 = "terraform-aws-modules/vpc/aws"
  name                   = each.value["name"]
  cidr                   = each.value["cidr"]
  azs                    = var.availability_zones
  private_subnets        = each.value["private_subnets"]
  public_subnets         = each.value["public_subnets"]
  public_subnet_tags     = each.value["public_subnet_tags"]
  private_subnet_tags    = each.value["private_subnet_tags"]
  enable_nat_gateway     = each.value["nat_enable"]
  single_nat_gateway     = each.value["single_nat_gateway"]
  one_nat_gateway_per_az = each.value["one_nat_gateway_per_az"]
}
