resource "incus_network" "kubeadm" {
  name = "kubeadm"

  config = {
    "ipv4.address" = var.network_address
    "ipv4.nat"     = "true"
  }
}
