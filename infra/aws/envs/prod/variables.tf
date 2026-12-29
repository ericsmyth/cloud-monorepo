variable "aws_region" {
  description = "AWS region for regional resources like S3."
  type        = string
}

variable "environment" {
  description = "Deployment environment."
  type        = string
  default     = "prod"
}

variable "llc_project_name" {
  description = "Short project name used for LLC site naming and tags."
  type        = string
}

variable "llc_site_bucket_name" {
  description = "Explicit S3 bucket name for LLC site assets."
  type        = string
}

variable "llc_domain_name" {
  description = "Primary domain name for the LLC site."
  type        = string
}

variable "llc_hosted_zone_id" {
  description = "Route53 hosted zone ID for the LLC domain."
  type        = string
}

variable "llc_acm_certificate_arn" {
  description = "ARN of an existing ACM certificate in us-east-1 for the LLC site."
  type        = string
}

variable "mail_record_name" {
  description = "Subdomain label for mail DNS. Use an empty string for the root domain."
  type        = string
  default     = ""
}

variable "mail_ttl" {
  description = "TTL for the mail MX record."
  type        = number
  default     = 300
}

variable "mail_mx_records" {
  description = "MX records for the domain mail provider."
  type = list(object({
    priority = number
    value    = string
  }))
  default = []
}

variable "portfolio_domain_name" {
  description = "Domain name for the portfolio site, such as portfolio.example.com."
  type        = string
}

variable "portfolio_hosted_zone_id" {
  description = "Route53 hosted zone ID for the portfolio's parent domain."
  type        = string
}

variable "github_repository" {
  description = "GitHub repository allowed to deploy, as owner/name."
  type        = string

  validation {
    condition     = can(regex("^[A-Za-z0-9-]+/[A-Za-z0-9._-]+$", var.github_repository))
    error_message = "Use the form owner/name, such as octo-org/octo-repo."
  }
}

variable "github_oidc_provider_arn" {
  description = "ARN of an existing GitHub OIDC provider in this account. Leave unset to create one."
  type        = string
  default     = null
}

variable "tags" {
  description = "Shared tags such as Owner. Do not set Project here; each site sets it from its project name."
  type        = map(string)
  default     = {}
}
