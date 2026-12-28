# static-site

Hosts a static website in a private S3 bucket behind CloudFront, with a Route 53 record for its domain.

## What it creates

- S3 bucket with versioning, encryption and all public access blocked
- CloudFront distribution that redirects HTTP to HTTPS (TLS 1.2 or newer)
- Origin Access Control and a bucket policy, so only this distribution can read the bucket
- Route 53 alias record pointing the domain at CloudFront
- Optional CloudFront function that finds `index.html` for sub-pages

## Before you use it

You need a Route 53 hosted zone and an ACM certificate that covers the domain. The certificate must be in `us-east-1`, whichever region the bucket uses.

## Example

```hcl
module "example_site" {
  source = "../../modules/static-site"

  project_name        = "example-site"
  environment         = "prod"
  domain_name         = "www.example.com"
  hosted_zone_id      = var.hosted_zone_id
  acm_certificate_arn = var.acm_certificate_arn
}
```

`domain_name` can be a root domain or a subdomain in the hosted zone.

## Inputs

| Name | Required | Default | Description |
| :--- | :------- | :------ | :---------- |
| `project_name` | Yes | | Short name used in resource names and tags |
| `environment` | Yes | | Environment name, such as `prod` |
| `domain_name` | Yes | | Domain the site is served from |
| `hosted_zone_id` | Yes | | Route 53 hosted zone for the domain |
| `acm_certificate_arn` | Yes | | Certificate in `us-east-1` |
| `site_bucket_name` | No | `null` | Bucket name. If unset, it's built from the project, environment and domain. |
| `default_root_object` | No | `index.html` | File served at the root address |
| `enable_directory_index` | No | `false` | Serves `about/index.html` for `/about/` and `/about`. Turn on for sites with more than one page. |
| `price_class` | No | `PriceClass_100` | Which CloudFront locations are used |
| `enable_ipv6` | No | `true` | Turns on IPv6 for the distribution |
| `tags` | No | `{}` | Extra tags for resources |

## Outputs

| Name | Description |
| :--- | :---------- |
| `bucket_name` | Bucket to upload the site to |
| `bucket_arn` | Bucket ARN, for IAM policies |
| `cloudfront_distribution_arn` | Distribution ARN, for IAM policies |
| `cloudfront_distribution_id` | Needed to clear the cache after a deploy |
| `cloudfront_distribution_domain_name` | CloudFront's own address for the site |
| `site_url` | Public address of the site |

## Current limits

- **Sub-pages:** these return an error unless `enable_directory_index` is on. With it on, a file whose name has no dot can't be served directly.
- **Error pages:** there is no custom page for missing files.
- **IPv6 DNS:** the module creates an A record but no AAAA record, so visitors reach the domain over IPv4.
