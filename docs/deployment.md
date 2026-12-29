# Deployment

Infrastructure and site content are deployed separately. Terraform is run by hand. GitHub Actions deploys each site from its own workflow, so a change to one does not deploy the other.

Both workflows call [`.github/workflows/reusable-static-site.yml`](../.github/workflows/reusable-static-site.yml) for install, build, upload and cache invalidation. Site-specific values stay in the caller files.

## Infrastructure

Terraform creates the buckets, CloudFront distributions, DNS records and the portfolio's deploy role. Run it when the infrastructure changes, not for content updates.

The [prod environment README](../infra/aws/envs/prod/README.md) covers the state bucket, variables and commands. Always read the `plan` output before running `apply`.

Before the first run you need:

- a Route 53 hosted zone for each domain
- an ACM certificate in `us-east-1` for the LLC site (Terraform creates the one for the portfolio)
- an S3 bucket for Terraform state

## LLC site

[`deploy-llc-site.yml`](../.github/workflows/deploy-llc-site.yml) runs when a change to the site, its example config or its config scripts reaches `main`. It can also be started by hand from the Actions tab.

It then:

1. installs dependencies
2. writes the real config from a GitHub secret
3. copies that file into the app and builds the site
4. uploads the files to S3, deleting any that are no longer in the build
5. clears the CloudFront cache

### GitHub settings

The workflow uses the `prod` environment and stored AWS keys.

| Type | Name |
| :--- | :--- |
| Secret | `AWS_ACCESS_KEY_ID` |
| Secret | `AWS_SECRET_ACCESS_KEY` |
| Secret | `LLC_SITE_CONFIG_JSON` |
| Variable | `AWS_REGION` |
| Variable | `LLC_SITE_S3_BUCKET_NAME` |
| Variable | `LLC_SITE_CLOUDFRONT_DISTRIBUTION_ID` |

The last two values come from the Terraform outputs `llc_bucket_name` and `llc_cloudfront_distribution_id`. GitHub variable names stay as they are.

### Undo a bad deploy

Revert the commit on `main`. If it touched the paths above, the workflow deploys the previous version. If the problem was in the config secret, fix the secret and start the workflow by hand.

## Portfolio

[`deploy-portfolio.yml`](../.github/workflows/deploy-portfolio.yml) is a separate workflow. Pull requests that touch the portfolio type-check and build it. A push to `main` (or a run from the Actions tab) deploys it.

Deploy uses short-lived AWS credentials through OIDC. No AWS keys are stored. The IAM role only accepts jobs from this repository that run in the `portfolio` GitHub environment, and can only upload to the portfolio bucket and clear its cache.

It then:

1. type-checks and builds with the example config (the Check job)
2. writes the real config from a GitHub secret
3. builds again, failing if that file is missing instead of publishing example text
4. uploads the files to S3, deleting any that are no longer in the build
5. clears the CloudFront cache

### GitHub settings

Create a GitHub environment named `portfolio` and limit it to the `main` branch. Add these on that environment:

| Type | Name | Source |
| :--- | :--- | :----- |
| Secret | `PORTFOLIO_CONFIG_JSON` | Contents of `config/portfolio/prod/config.json` |
| Variable | `AWS_REGION` | Same region as the other AWS resources |
| Variable | `PORTFOLIO_S3_BUCKET_NAME` | Terraform output `portfolio_bucket_name` |
| Variable | `PORTFOLIO_CLOUDFRONT_DISTRIBUTION_ID` | Terraform output `portfolio_cloudfront_distribution_id` |
| Variable | `PORTFOLIO_DEPLOY_ROLE_ARN` | Terraform output `portfolio_deploy_role_arn` |

`AWS_REGION` can be a repository variable instead, shared with the LLC site.

### Undo a bad deploy

Revert the commit on `main`. If it touched the portfolio paths, the workflow deploys the previous version. If the problem was in the config secret, fix the secret and start the workflow by hand.
