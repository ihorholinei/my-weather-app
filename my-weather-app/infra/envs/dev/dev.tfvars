region          = "us-east-1"
cluster_name    = "weather-eks-dev"

vpc_cidr        = "10.10.0.0/16"
public_subnets  = ["10.10.1.0/24","10.10.2.0/24"]
azs             = ["us-east-1a","us-east-1b"]
core_capacity_type = "ON_DEMAND"