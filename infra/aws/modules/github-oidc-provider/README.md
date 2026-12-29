# github-oidc-provider

Creates the GitHub Actions OIDC identity provider for an AWS account. AWS allows only one of these per account.

If the account already has this provider, pass its ARN into `github-oidc-deploy` instead of calling this module.

## Inputs

| Name | Required | Description |
| :--- | :------- | :---------- |
| `tags` | No | Tags on the provider |

## Outputs

| Name | Description |
| :--- | :---------- |
| `arn` | Provider ARN, passed to `github-oidc-deploy` |
| `url` | Issuer host used in IAM trust conditions |
