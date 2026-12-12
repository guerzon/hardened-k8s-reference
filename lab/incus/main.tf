locals {
  instances = merge([
    for role, pool in var.node_pools : {
      for index in range(pool.count) :
      "${role}-${index + 1}" => {
        role   = role
        cpu    = pool.cpu
        memory = pool.memory
        disk   = pool.disk
      }
    }
  ]...)
}

resource "incus_instance" "nodes" {
  for_each = local.instances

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
          name                = "ubuntu"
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
