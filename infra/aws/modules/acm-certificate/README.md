# acm-certificate

Requests an ACM certificate in `us-east-1` and proves ownership with a Route 53 record. CloudFront only accepts certificates from that region.

## Before you use it

The root module must pass both the default AWS provider and an `aws.us_east_1` alias:

```hcl
module "example_certificate" {
  source = "../../modules/acm-certificate"

  providers = {
    aws           = aws
    aws.us_east_1 = aws.us_east_1
  }

  domain_name    = "www.example.com"
  hosted_zone_id = var.hosted_zone_id
}
```

## Inputs

| Name | Required | Description |
| :--- | :------- | :---------- |
| `domain_name` | Yes | Hostname on the certificate |
| `hosted_zone_id` | Yes | Route 53 zone used for DNS validation |
| `tags` | No | Tags on the certificate |

## Outputs

| Name | Description |
| :--- | :---------- |
| `certificate_arn` | Issued certificate ARN. Using it makes Terraform wait for validation. |
| `domain_name` | Hostname on the certificate |
