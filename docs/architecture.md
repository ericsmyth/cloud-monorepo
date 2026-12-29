# Architecture

This repo holds two static sites and the AWS infrastructure to host them. Both are live.

## Hosting

Both sites use the [`static-site` module](../infra/aws/modules/static-site/README.md).

```mermaid
flowchart LR
  visitor[Visitor] -->|looks up domain| dns[Route 53]
  visitor -->|HTTPS| cdn[CloudFront]
  cert[ACM certificate] -.-> cdn
  cdn -->|signed requests| bucket[Private S3 bucket]
  ci[GitHub Actions] -->|uploads files| bucket
  ci -->|clears cache| cdn
```

- **S3** stores the built files. The bucket blocks all public access.
- **CloudFront** serves the files over HTTPS and redirects HTTP. It signs its requests to S3 using Origin Access Control, and the bucket policy accepts only that distribution.
- **Route 53** points the domain at CloudFront.
- **ACM** provides the certificate, which must be in `us-east-1` for CloudFront. Terraform creates the one for the portfolio. The one for the LLC site was created by hand.

There are no servers to run or patch.

## How each site gets its content

The two sites handle config differently.

| | LLC site | Portfolio |
| :-- | :-- | :-- |
| When config is read | In the browser, on each visit | At build time |
| What's in the HTML | Example text, replaced by JavaScript | The real content |
| If config is invalid | An error in the browser console | The build stops |
| To change content | Replace `config.json` | Rebuild and deploy |

[Decisions](decisions.md) explains why the portfolio changed approach.

## Terraform layout

- `infra/aws/modules/` holds reusable capabilities: `static-site`, `acm-certificate`, `github-oidc-provider`, `github-oidc-deploy` and `mail-dns`.
- `infra/aws/envs/prod/` composes those modules. The LLC site is in `main_llc.tf` and the portfolio is in `main_portfolio.tf`.
- State is stored in a separate S3 bucket, created by hand before the first run.

## Deploy

Each site has its own GitHub Actions workflow. Shared build and upload steps live in a reusable workflow. The portfolio assumes an IAM role through OIDC. The LLC site still uses stored access keys.

## Planned

- **AI projects:** the data pipeline will produce the documents that the GraphRAG platform uses. Their demos will run on sample data in the browser.
