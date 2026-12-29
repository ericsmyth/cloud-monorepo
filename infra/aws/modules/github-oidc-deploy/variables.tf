variable "role_name" {
  description = "IAM role name. Changing this replaces the role."
  type        = string
}

variable "role_description" {
  description = "Description shown in IAM."
  type        = string
}

variable "policy_name" {
  description = "Inline policy name on the role. Changing this replaces the policy."
  type        = string
}

variable "github_repository" {
  description = "GitHub repository allowed to assume the role, as owner/name."
  type        = string
}

variable "github_environment" {
  description = "GitHub environment name that deploy jobs must use."
  type        = string
}

variable "oidc_provider_arn" {
  description = "ARN of the GitHub OIDC provider in this account."
  type        = string
}

variable "bucket_arn" {
  description = "S3 bucket the role may upload to."
  type        = string
}

variable "cloudfront_distribution_arn" {
  description = "CloudFront distribution whose cache the role may clear."
  type        = string
}

variable "tags" {
  description = "Tags applied to the role."
  type        = map(string)
  default     = {}
}
