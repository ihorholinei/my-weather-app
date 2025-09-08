
locals {
  common_tags = {
    Project     = "weather-in-eks"
    Environment = "dev"
    ManagedBy   = "Terraform"
  }
}

module "vpc" {
  source = "../../modules/vpc"

  name            = "${var.cluster_name}-vpc"
  cidr            = var.vpc_cidr
  azs             = var.azs
  public_subnets  = var.public_subnets
  private_subnets = var.private_subnets

  enable_nat_gateway = true
  single_nat_gateway = true

  cluster_name = var.cluster_name
  tags         = local.common_tags
}

module "eks" {
  source = "../../modules/eks"

  cluster_name    = var.cluster_name
  cluster_version = "1.29"

  vpc_id     = module.vpc.vpc_id
  subnet_ids = module.vpc.public_subnet_ids   

  core_instance_types = var.core_instance_types
  core_capacity_type  = var.core_capacity_type
  core_desired_size   = var.core_desired_size
  core_min_size       = var.core_min_size
  core_max_size       = var.core_max_size

  tags = {
    Project     = "weather-in-eks"
    Environment = "dev"
    ManagedBy   = "Terraform"
  }
}

output "vpc_id"             {
     value = module.vpc.vpc_id 
     }
output "public_subnet_ids"  {
     value = module.vpc.public_subnet_ids
      }
output "private_subnet_ids" {
     value = module.vpc.private_subnet_ids 
     }