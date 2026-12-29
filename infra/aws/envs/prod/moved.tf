# Point Terraform at the new addresses so apply does not destroy live resources.

moved {
  from = aws_acm_certificate.portfolio
  to   = module.portfolio_certificate.aws_acm_certificate.this
}

moved {
  from = aws_acm_certificate_validation.portfolio
  to   = module.portfolio_certificate.aws_acm_certificate_validation.this
}

moved {
  from = aws_route53_record.portfolio_certificate_validation
  to   = module.portfolio_certificate.aws_route53_record.validation
}

moved {
  from = aws_iam_openid_connect_provider.github[0]
  to   = module.github_oidc[0].aws_iam_openid_connect_provider.this
}

moved {
  from = aws_iam_role.portfolio_deploy
  to   = module.portfolio_github_deploy.aws_iam_role.this
}

moved {
  from = aws_iam_role_policy.portfolio_deploy
  to   = module.portfolio_github_deploy.aws_iam_role_policy.this
}
