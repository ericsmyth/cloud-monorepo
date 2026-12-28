# Deployment

Infrastructure and site content are deployed separately. Terraform is run by hand, and GitHub Actions deploys the LLC site.

## Infrastructure

Terraform creates the bucket, CloudFront distribution and DNS records. Run it when the infrastructure changes, not for content updates.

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
3. builds the site
4. uploads the files to S3, deleting any that are no longer in the build
5. clears the CloudFront cache

### GitHub settings

The workflow uses the `prod` environment.

| Type | Name |
| :--- | :--- |
| Secret | `AWS_ACCESS_KEY_ID` |
| Secret | `AWS_SECRET_ACCESS_KEY` |
| Secret | `LLC_SITE_CONFIG_JSON` |
| Variable | `AWS_REGION` |
| Variable | `LLC_SITE_S3_BUCKET_NAME` |
| Variable | `LLC_SITE_CLOUDFRONT_DISTRIBUTION_ID` |

The last two values come from the Terraform outputs `bucket_name` and `cloudfront_distribution_id`.

### Undo a bad deploy

Revert the commit on `main`. If it touched the paths above, the workflow deploys the previous version. If the problem was in the config secret, fix the secret and start the workflow by hand.

## Portfolio (planned)

The portfolio isn't deployed yet. Its workflow will:

- use short-lived AWS credentials through OIDC, with no stored keys
- set `PORTFOLIO_CONFIG`, so a missing config fails the build instead of publishing example text
- run only when the portfolio changes
