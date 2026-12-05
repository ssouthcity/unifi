data "unifi_client_qos_rate" "default" {
  name = "Default"
}

data "unifi_ap_group" "all_aps" {
  name = "All APs"
}

resource "unifi_wlan" "home" {
  name     = "Conflux"
  security = "wpapsk"

  passphrase_wo         = var.wlan_home_passphrase
  passphrase_wo_version = 1

  network_id    = unifi_network.home.id
  user_group_id = data.unifi_client_qos_rate.default.id
  ap_group = {
    ids = [data.unifi_ap_group.all_aps.id]
  }

  wpa3 = {
    support    = true
    transition = true
  }
}

resource "unifi_wlan" "iot" {
  name     = "Conflux - IoT"
  security = "wpapsk"

  passphrase_wo         = var.wlan_iot_passphrase
  passphrase_wo_version = 1

  network_id    = unifi_network.iot.id
  user_group_id = data.unifi_client_qos_rate.default.id
  ap_group = {
    ids = [data.unifi_ap_group.all_aps.id]
  }

  wpa3 = {
    support    = true
    transition = true
  }
}

resource "unifi_wlan" "guest" {
  name     = "Conflux - Guest"
  security = "wpapsk"

  passphrase_wo         = var.wlan_guest_passphrase
  passphrase_wo_version = 1

  network_id    = unifi_network.guest.id
  user_group_id = data.unifi_client_qos_rate.default.id
  ap_group = {
    ids = [data.unifi_ap_group.all_aps.id]
  }

  wpa3 = {
    support    = true
    transition = true
  }
}
