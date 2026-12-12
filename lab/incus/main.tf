resource "incus_instance" "nodes" {
  for_each = var.nodes

  name  = each.key
  image = var.image
  type  = "virtual-machine"

  profiles = [incus_profile.kubeadm.name]

  config = {
    "limits.cpu"    = tostring(each.value.cpu)
    "limits.memory" = each.value.memory
    "cloud-init.user-data" = "#cloud-config\n${yamlencode({
      users = [
        {
          name                = var.ssh_user
          groups              = ["sudo"]
          shell               = "/bin/bash"
          sudo                = "ALL=(ALL) NOPASSWD:ALL"
          ssh_authorized_keys = [var.ssh_public_key]
        }
      ]
      packages = ["qemu-guest-agent", "ssh"]
      runcmd   = [["systemctl", "enable", "ssh"]]
    })}"
  }

  device {
    name = "eth0"
    type = "nic"
    properties = {
      network        = incus_network.kubeadm.name
      "ipv4.address" = each.value.ip
    }
  }

  device {
    name = "root"
    type = "disk"

    properties = {
      path = "/"
      pool = "default"
      size = each.value.disk
    }
  }

  wait_for {
    type = "agent"
  }
}
