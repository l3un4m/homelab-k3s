output "configured_records" {
  description = "Summary of managed DNS records"
  value = {
    for subdomain, record in porkbun_dns_record.subdomains :
    "${subdomain}.${var.domain}" => "${record.type} -> ${record.content} (ID: ${record.id})"
  }
}
