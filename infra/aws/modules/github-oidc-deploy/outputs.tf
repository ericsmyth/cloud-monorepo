output "role_arn" {
  description = "IAM role GitHub Actions should assume."
  value       = aws_iam_role.this.arn
}
