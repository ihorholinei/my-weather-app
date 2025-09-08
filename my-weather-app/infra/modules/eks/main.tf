terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.56"
    }
  }
}

module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "~> 20.14"

  cluster_name    = var.cluster_name
  cluster_version = var.cluster_version

  vpc_id     = var.vpc_id
  subnet_ids = var.subnet_ids

  enable_irsa = true
  cluster_endpoint_public_access = true

  eks_managed_node_groups = {
    core = {
      name             = "core"
      use_name_prefix  = false
      desired_size   = var.core_desired_size
      min_size       = var.core_min_size
      max_size       = var.core_max_size
      instance_types = var.core_instance_types
      capacity_type  = var.core_capacity_type
      labels = { role = "core" }
      
    }
  }

  tags = var.tags
}