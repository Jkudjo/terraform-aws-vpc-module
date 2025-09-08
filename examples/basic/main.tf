# =============================================================================
# Basic VPC Example
# =============================================================================

terraform {
  required_version = ">= 1.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

# =============================================================================
# VPC Module
# =============================================================================

module "vpc" {
  source = "../../"

  name_prefix = "basic-example"
  vpc_cidr    = "10.0.0.0/16"
  
  availability_zones_count = 2
  enable_nat_gateway      = true
  
  tags = {
    Environment = "development"
    Project     = "terraform-vpc-module"
    Owner       = "DevOps Team"
    ManagedBy   = "terraform"
  }
}

# =============================================================================
# Outputs
# =============================================================================

output "vpc_id" {
  description = "ID of the VPC"
  value       = module.vpc.vpc_id
}

output "public_subnet_ids" {
  description = "List of IDs of public subnets"
  value       = module.vpc.public_subnet_ids
}

output "private_subnet_ids" {
  description = "List of IDs of private subnets"
  value       = module.vpc.private_subnet_ids
}

output "web_security_group_id" {
  description = "ID of the web security group"
  value       = module.vpc.web_security_group_id
}
