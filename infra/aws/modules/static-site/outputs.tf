output "bucket_name" {
  description = "S3 bucket name used to store static site assets."
  value       = aws_s3_bucket.site.bucket
}

output "bucket_arn" {
  description = "ARN of the S3 bucket, for IAM policies."
  value       = aws_s3_bucket.site.arn
}

output "cloudfront_distribution_arn" {
  description = "ARN of the CloudFront distribution, for IAM policies."
  value       = aws_cloudfront_distribution.site.arn
}

output "cloudfront_distribution_id" {
  description = "CloudFront distribution ID."
  value       = aws_cloudfront_distribution.site.id
}

output "cloudfront_distribution_domain_name" {
  description = "CloudFront distribution domain name."
  value       = aws_cloudfront_distribution.site.domain_name
}

output "site_url" {
  description = "Primary site URL."
  value       = "https://${var.domain_name}"
}