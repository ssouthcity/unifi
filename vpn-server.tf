resource "unifi_vpn_server" "wireguard" {
  name   = "vpn-server-wireguard"
  subnet = "10.128.0.1/24"

  wireguard = {}
}
