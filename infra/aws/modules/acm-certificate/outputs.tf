output "certificate_arn" {
  description = "ARN of the issued certificate. Using this value makes callers wait for validation."
  value       = aws_acm_certificate_validation.this.certificate_arn
}

output "domain_name" {
  description = "Hostname on the certificate."
  value       = aws_acm_certificate.this.domain_name
}
