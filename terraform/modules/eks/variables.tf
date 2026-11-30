variable "project_name" {
  type = string
}

variable "environment" {
  type = string
}

variable "vpc_id" {
  type = string
}

variable "private_subnet_ids" {
  type = list(string)
}

variable "cluster_version" {
  type        = string
  description = "EKS control plane minor version, e.g. 1.34. EKS cannot skip minors or downgrade."

  validation {
    condition     = can(regex("^1[.][0-9]+$", var.cluster_version))
    error_message = "cluster_version must be a minor version like 1.34 (no patch component)."
  }
}

variable "admin_iam_arn" {
  type        = string
  description = "IAM user/role ARN to grant EKS cluster admin access"
}

variable "gha_role_arn" {
  type        = string
  description = "GitHub Actions IAM role ARN to grant EKS cluster admin access for deployments"
}
