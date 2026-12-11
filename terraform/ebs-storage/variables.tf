variable "aws_region" {
  description = "AWS region where the EKS cluster is running."
  type        = string
}

variable "cluster_name" {
  description = "Name of the existing EKS cluster."
  type        = string
  default     = "my-cluster"
}
