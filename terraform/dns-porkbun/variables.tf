variable "domain" {
  description = "Your registered Porkbun root domain (e.g., example.com)"
  type        = string
}

variable "dns_records" {
  description = "Map of subdomain names to DNS record definitions"
  type = map(object({
    type    = string
    content = string
    ttl     = optional(string, "600")
  }))
}
