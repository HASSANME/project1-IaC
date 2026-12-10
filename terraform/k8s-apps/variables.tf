variable "aws_region" {
  type        = string
  description = "AWS region where the EKS cluster lives"
}

variable "cluster_name" {
  type        = string
  description = "Name of the EKS cluster provisioned by terraform/infra"
}
 