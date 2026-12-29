terraform {
  required_version = ">= 1.10"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region  = var.aws_region
  profile = var.aws_profile

  default_tags {
    tags = {
      Project     = var.project_tag
      Environment = var.environment
    }
  }
}

variable "project_name" {
  type    = string
  default = "AWS Cloud Engineering Portfolio"
}

output "welcome_message" {
  value = "Welcome to ${var.project_name}"
}

data "aws_caller_identity" "current" {}

output "aws_identity" {
  value = data.aws_caller_identity.current.arn
}

module "network" {
  source = "./modules/network"

  name_prefix        = var.name_prefix
  project_tag        = var.project_tag
  environment        = var.environment
  availability_zones = ["${var.aws_region}a", "${var.aws_region}b"]
}

module "compute" {
  source = "./modules/compute"

  name_prefix = var.name_prefix
  project_tag = var.project_tag
  environment = var.environment

  vpc_id             = module.network.vpc_id
  public_subnet_ids  = module.network.public_subnet_ids
  private_subnet_ids = module.network.private_subnet_ids
}