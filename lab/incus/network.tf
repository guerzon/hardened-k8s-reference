resource "incus_network" "kubeadm" {
  name = "kubeadm"

  config = {
    "ipv4.address" = "10.150.11.1/24"
    "ipv4.nat"     = "true"
  }
}
