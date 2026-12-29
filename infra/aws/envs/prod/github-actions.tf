# Lets GitHub Actions deploy the portfolio with short-lived credentials.
# GitHub signs a token for each workflow run, and AWS swaps it for credentials
# that expire within an hour. No AWS keys are stored in GitHub.

locals {
  # Must match the environment named in the deploy workflow.
  portfolio_github_environment = "portfolio"
}

# One per AWS account. Set var.github_oidc_provider_arn to reuse an existing one.
module "github_oidc" {
  count  = var.github_oidc_provider_arn == null ? 1 : 0
  source = "../../modules/github-oidc-provider"

  tags = merge(var.tags, { Project = "github-oidc" })
}

locals {
  github_oidc_provider_arn = coalesce(
    var.github_oidc_provider_arn,
    one(module.github_oidc[*].arn),
  )
}

module "portfolio_github_deploy" {
  source = "../../modules/github-oidc-deploy"

  role_name        = "${local.portfolio_project_name}-${var.environment}-github-deploy"
  role_description = "Used by GitHub Actions to deploy the portfolio"
  policy_name      = "deploy-portfolio"

  github_repository  = var.github_repository
  github_environment = local.portfolio_github_environment
  oidc_provider_arn  = local.github_oidc_provider_arn

  bucket_arn                  = module.portfolio.bucket_arn
  cloudfront_distribution_arn = module.portfolio.cloudfront_distribution_arn

  tags = local.portfolio_tags
}
