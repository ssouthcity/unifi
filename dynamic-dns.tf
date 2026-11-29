resource "unifi_dynamic_dns" "cloudflare" {
  service = "cloudflare"

  host_name = "unifi.${var.dynamic_dns_cloudflare_zone}"

  interface = "wan"

  login    = var.dynamic_dns_cloudflare_zone
  password = var.dynamic_dns_cloudflare_api_token
}
