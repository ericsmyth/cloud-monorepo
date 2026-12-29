output "llc_bucket_name" {
  description = "S3 bucket name for the LLC site."
  value       = module.llc_site.bucket_name
}

output "llc_cloudfront_distribution_id" {
  description = "CloudFront distribution ID for the LLC site."
  value       = module.llc_site.cloudfront_distribution_id
}

output "llc_cloudfront_distribution_domain_name" {
  description = "CloudFront distribution domain name for the LLC site."
  value       = module.llc_site.cloudfront_distribution_domain_name
}

output "llc_site_url" {
  description = "Public address of the LLC site."
  value       = module.llc_site.site_url
}

output "mail_mx_record_fqdn" {
  description = "FQDN for the mail MX record."
  value       = module.mail_dns.mx_record_fqdn
}

output "portfolio_bucket_name" {
  description = "S3 bucket name for the portfolio."
  value       = module.portfolio.bucket_name
}

output "portfolio_cloudfront_distribution_id" {
  description = "CloudFront distribution ID for the portfolio."
  value       = module.portfolio.cloudfront_distribution_id
}

output "portfolio_site_url" {
  description = "Public address of the portfolio."
  value       = module.portfolio.site_url
}

output "portfolio_deploy_role_arn" {
  description = "IAM role GitHub Actions uses to deploy the portfolio."
  value       = module.portfolio_github_deploy.role_arn
}
