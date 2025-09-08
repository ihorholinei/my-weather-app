variable "cluster_name" {
  type        = string

}

variable "cluster_version" {
  type        = string
  default     = "1.29"
}

variable "vpc_id" {
  type        = string
}

variable "subnet_ids" {
  type        = list(string)
  description = "Сабнети для control plane/нод (краще приватні, але можна публічні для демо)"
}

# Мінімальна core node group (дешево)
variable "core_instance_types" {
  type        = list(string)
  description = "Тип(и) інстансів для core-групи"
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
  description = "Мінімум нод у core-групі"
  default     = 1
}

variable "core_max_size" {
  type        = number
  description = "Максимум нод у core-групі"
  default     = 1
}

variable "tags" {
  type        = map(string)
  description = "Додаткові теги"
  default     = {}
}