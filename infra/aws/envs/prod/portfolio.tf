# Portfolio site and its certificate. The LLC site is in main.tf.

locals {
  portfolio_project_name = "portfolio"

  # var.tags sets Project for the LLC site, so replace it here.
  portfolio_tags = merge(var.tags, { Project = local.portfolio_project_name })
}

resource "aws_acm_certificate" "portfolio" {
  provider = aws.us_east_1

  domain_name       = var.portfolio_domain_name
  validation_method = "DNS"

  tags = local.portfolio_tags

  # If the certificate is ever replaced, create the new one first so
  # CloudFront always has a valid certificate.
  lifecycle {
    create_before_destroy = true
  }
}

# Proves to AWS that we control the domain. Keep this record in place, because
# AWS checks it again each time it renews the certificate.
resource "aws_route53_record" "portfolio_certificate_validation" {
  for_each = {
    for option in aws_acm_certificate.portfolio.domain_validation_options :
    option.domain_name => option
  }

  zone_id = var.portfolio_hosted_zone_id
  name    = each.value.resource_record_name
  type    = each.value.resource_record_type
  records = [each.value.resource_record_value]
  ttl     = 300
}

# Creates nothing in AWS. It waits until the certificate has been issued.
resource "aws_acm_certificate_validation" "portfolio" {
  provider = aws.us_east_1

  certificate_arn         = aws_acm_certificate.portfolio.arn
  validation_record_fqdns = [for record in aws_route53_record.portfolio_certificate_validation : record.fqdn]
}

module "portfolio" {
  source = "../../modules/static-site"

  project_name   = local.portfolio_project_name
  environment    = var.environment
  domain_name    = var.portfolio_domain_name
  hosted_zone_id = var.portfolio_hosted_zone_id

  # Using the validation's ARN makes CloudFront wait for an issued certificate.
  acm_certificate_arn = aws_acm_certificate_validation.portfolio.certificate_arn

  enable_directory_index = true

  tags = local.portfolio_tags
}
