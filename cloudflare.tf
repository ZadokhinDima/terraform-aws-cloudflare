import {
  to = cloudflare_zone.main
  id = var.cloudflare_zone_id
}

resource "cloudflare_zone" "main" {
  name    = "dmytroz.pp.ua"
  account = {
    id = var.cloudflare_account_id
  }
}

resource "cloudflare_dns_record" "internal_ns" {
  for_each = toset(aws_route53_zone.internal.name_servers)

  zone_id = cloudflare_zone.main.id
  name    = "internal"
  type    = "NS"
  content = each.value
  ttl     = 300
}
