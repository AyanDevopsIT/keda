variable "region" {
  type        = string
  default     = "us-east-1"
  description = "AWS region for EKS cluster"
}

variable "cluster_name" {
  type        = string
  default     = "keda-demo"
  description = "EKS cluster name"
}

variable "vpc_cidr" {
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnets" {
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24"]
}

variable "private_subnets" {
  type        = list(string)
  default     = ["10.0.11.0/24", "10.0.12.0/24", "10.0.13.0/24"]
}

variable "keda_version" {
  type        = string
  default     = "2.14.2"
  description = "KEDA Helm chart version"
}