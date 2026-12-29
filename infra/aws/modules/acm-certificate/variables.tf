variable "domain_name" {
  description = "Hostname to put on the certificate, such as site.example.com."
  type        = string
}

variable "hosted_zone_id" {
  description = "Route 53 hosted zone used to prove control of the domain."
  type        = string
}

variable "tags" {
  description = "Tags applied to the certificate."
  type        = map(string)
  default     = {}
}
