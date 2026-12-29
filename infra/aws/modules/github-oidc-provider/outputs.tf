output "arn" {
  description = "ARN of the GitHub OIDC provider."
  value       = aws_iam_openid_connect_provider.this.arn
}

output "url" {
  description = "Issuer URL without https://, used in IAM trust conditions."
  value       = "token.actions.githubusercontent.com"
}
