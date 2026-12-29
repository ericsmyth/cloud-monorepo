module "llc_site" {
  source = "../../modules/static-site"

  project_name        = var.llc_project_name
  site_bucket_name    = var.llc_site_bucket_name
  environment         = var.environment
  domain_name         = var.llc_domain_name
  hosted_zone_id      = var.llc_hosted_zone_id
  acm_certificate_arn = var.llc_acm_certificate_arn

  default_root_object = "index.html"
  price_class         = "PriceClass_100"

  tags = merge(var.tags, { Project = var.llc_project_name })
}

module "mail_dns" {
  source         = "../../modules/mail-dns"
  hosted_zone_id = var.llc_hosted_zone_id
  domain_name    = var.llc_domain_name
  record_name    = var.mail_record_name
  ttl            = var.mail_ttl
  mx_records     = var.mail_mx_records
}
