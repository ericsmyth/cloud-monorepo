# Architecture

This repo holds two static sites and the AWS infrastructure to host them. The LLC site is live. The portfolio is built, and its hosting is planned.

## Hosting

The LLC site runs on this design today, and the portfolio will use it too. It is defined once, in the [`static-site` module](../infra/aws/modules/static-site/README.md).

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

- `infra/aws/modules/` holds reusable modules: `static-site` for hosting and `mail-dns` for mail records.
- `infra/aws/envs/prod/` calls those modules with production values. The LLC site is in `main.tf` and the portfolio is in `portfolio.tf`.
- State is stored in a separate S3 bucket, created by hand before the first run.

## Planned

- **Portfolio launch:** hosting is defined in Terraform. The deploy workflow uses a dedicated IAM role and GitHub environment, separate from the LLC site. The portfolio turns on the module's `enable_directory_index` option, a small CloudFront function that finds the right file for pages such as `/projects/ai-data-pipeline/`.
- **AI projects:** the data pipeline will produce the documents that the GraphRAG platform uses. Their demos will run on sample data in the browser.
