variable "homelab_wireguard_private_key" {
  type        = string
  description = "Wireguard private key for the homelab subnet"
  sensitive   = true
  ephemeral   = true
}

variable "dynamic_dns_cloudflare_zone" {
  type        = string
  description = "Cloudflare zone for dynamic dns record"
}

variable "dynamic_dns_cloudflare_api_token" {
  type        = string
  description = <<-EOT
    Cloudflare api token for dynamic dns record.

    Token must have edit DNS permission on the zone supplied
    via `var.dynamic_dns_cloudflare_zone`
  EOT
  sensitive   = true
}
