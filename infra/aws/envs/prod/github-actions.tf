# Lets GitHub Actions deploy the portfolio with short-lived credentials.
# GitHub signs a token for each workflow run, and AWS swaps it for credentials
# that expire within an hour. No AWS keys are stored in GitHub.

locals {
  github_oidc_url = "token.actions.githubusercontent.com"

  # Must match the environment named in the deploy workflow.
  portfolio_github_environment = "portfolio"
}

# One per AWS account. Set var.github_oidc_provider_arn to reuse an existing one.
resource "aws_iam_openid_connect_provider" "github" {
  count = var.github_oidc_provider_arn == null ? 1 : 0

  url            = "https://${local.github_oidc_url}"
  client_id_list = ["sts.amazonaws.com"]

  tags = var.tags
}

locals {
  github_oidc_provider_arn = coalesce(
    var.github_oidc_provider_arn,
    one(aws_iam_openid_connect_provider.github[*].arn),
  )
}

resource "aws_iam_role" "portfolio_deploy" {
  name        = "${local.portfolio_project_name}-${var.environment}-github-deploy"
  description = "Used by GitHub Actions to deploy the portfolio"

  # Who can use the role: only jobs in this repository that run in the
  # portfolio environment. Other repos, branches and environments are refused.
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect    = "Allow"
      Principal = { Federated = local.github_oidc_provider_arn }
      Action    = "sts:AssumeRoleWithWebIdentity"
      Condition = {
        StringEquals = {
          "${local.github_oidc_url}:aud" = "sts.amazonaws.com"
          "${local.github_oidc_url}:sub" = "repo:${var.github_repository}:environment:${local.portfolio_github_environment}"
        }
      }
    }]
  })

  tags = local.portfolio_tags
}

# What the role can do: upload to the portfolio bucket and clear its cache.
resource "aws_iam_role_policy" "portfolio_deploy" {
  name = "deploy-portfolio"
  role = aws_iam_role.portfolio_deploy.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid      = "ListBucket"
        Effect   = "Allow"
        Action   = "s3:ListBucket"
        Resource = module.portfolio.bucket_arn
      },
      {
        Sid      = "SyncFiles"
        Effect   = "Allow"
        Action   = ["s3:GetObject", "s3:PutObject", "s3:DeleteObject"]
        Resource = "${module.portfolio.bucket_arn}/*"
      },
      {
        Sid      = "ClearCache"
        Effect   = "Allow"
        Action   = "cloudfront:CreateInvalidation"
        Resource = module.portfolio.cloudfront_distribution_arn
      },
    ]
  })
}
