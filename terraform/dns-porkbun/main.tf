resource "porkbun_dns_record" "subdomains" {
  for_each = var.dns_records

  domain  = var.domain
  name    = each.key
  type    = each.value.type
  content = each.value.content
  ttl     = each.value.ttl
}
