##############################################
# Terraform Configuration & AWS Provider
##############################################

terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  # Local backend — switch to S3 for team usage
  backend "local" {
    path = "terraform.tfstate"
  }
}

provider "aws" {
  region = var.region
}

# Fetch available AZs in the region
data "aws_availability_zones" "available" {
  state = "available"
}

