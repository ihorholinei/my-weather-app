variable "region" {
  type        = string
  default     = "us-east-1"
}

variable "cluster_name" {
  type        = string
  default     = "weather-eks-dev"
}

variable "vpc_cidr" {
  type        = string
}

variable "azs" {
  type        = list(string)
}

variable "public_subnets" {
  type        = list(string)

}


variable "private_subnets" {
  type        = list(string)
  default     = []
}


variable "enable_nat_gateway" {
  type        = bool
  default     = false
}

variable "single_nat_gateway" {
  type        = bool
  default     = true
}

# ----- EKS core node group (мінімально й дешево) -----
variable "core_instance_types" {
  type        = list(string)
  description = "Тип(и) інстансів для core-групи нод"
  default     = ["t3.small"]
}

variable "core_capacity_type" {
  type        = string
  description = "SPOT або ON_DEMAND"
  default     = "SPOT"
}

variable "core_desired_size" {
  type        = number
  description = "Бажана кількість нод у core-групі"
  default     = 1
}

variable "core_min_size" {
  type        = number
  description = "Мінімальна кількість нод у core-групі"
  default     = 1
}

variable "core_max_size" {
  type        = number
  description = "Максимальна кількість нод у core-групі"
  default     = 1
}