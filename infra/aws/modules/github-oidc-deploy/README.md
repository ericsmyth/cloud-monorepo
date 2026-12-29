# github-oidc-deploy

IAM role that GitHub Actions can assume through OIDC, limited to one repository, one GitHub environment, one S3 bucket and one CloudFront distribution.

Create the account-wide identity provider with `github-oidc-provider` (or pass an existing ARN) and call this module once per site.

## Inputs

| Name | Required | Description |
| :--- | :------- | :---------- |
| `role_name` | Yes | IAM role name. Changing it replaces the role. |
| `role_description` | Yes | Description shown in IAM |
| `policy_name` | Yes | Inline policy name. Changing it replaces the policy. |
| `github_repository` | Yes | `owner/name` of the repo allowed to deploy |
| `github_environment` | Yes | GitHub environment the job must run in |
| `oidc_provider_arn` | Yes | GitHub OIDC provider ARN |
| `bucket_arn` | Yes | Bucket the role may upload to |
| `cloudfront_distribution_arn` | Yes | Distribution whose cache the role may clear |
| `tags` | No | Tags on the role |

## Outputs

| Name | Description |
| :--- | :---------- |
| `role_arn` | Role ARN for the GitHub Actions `role-to-assume` setting |
