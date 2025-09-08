variable "name" {
  type        = string
 
}

variable "cidr" {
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


variable "cluster_name" {
  type        = string

}

variable "tags" {
  type        = map(string)
  default     = {}

}