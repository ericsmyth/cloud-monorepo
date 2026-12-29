# Portfolio site and its certificate. The LLC site is in main_llc.tf.

locals {
  portfolio_project_name = "portfolio"
  portfolio_tags         = merge(var.tags, { Project = local.portfolio_project_name })
}

module "portfolio_certificate" {
  source = "../../modules/acm-certificate"

  providers = {
    aws           = aws
    aws.us_east_1 = aws.us_east_1
  }

  domain_name    = var.portfolio_domain_name
  hosted_zone_id = var.portfolio_hosted_zone_id
  tags           = local.portfolio_tags
}

module "portfolio" {
  source = "../../modules/static-site"

  project_name   = local.portfolio_project_name
  environment    = var.environment
  domain_name    = var.portfolio_domain_name
  hosted_zone_id = var.portfolio_hosted_zone_id

  acm_certificate_arn    = module.portfolio_certificate.certificate_arn
  enable_directory_index = true

  tags = local.portfolio_tags
}
