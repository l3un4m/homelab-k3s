variable "domain" {
  description = "Your registered Porkbun root domain (e.g., example.com)"
  type        = string
}

variable "porkbun_api_key" {
  description = "Porkbun API Key"
  type        = string
  sensitive   = true
}

variable "porkbun_secret_key" {
  description = "Porkbun Secret API Key"
  type        = string
  sensitive   = true
}

variable "dns_records" {
  description = "Map of subdomain names to DNS record definitions"
  type = map(object({
    type    = string
    content = string
    ttl     = optional(string, "600")
  }))
}
