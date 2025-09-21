variable "region" {
  description = "AWS region to deploy into"
  type        = string
  default     = "us-east-1"
}

variable "name" {
  description = "Base name for resources (cluster name, VPC name)"
  type        = string
  default     = "demo-eks"
}