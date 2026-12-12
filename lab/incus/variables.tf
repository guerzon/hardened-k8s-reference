variable "image" {
  description = "Incus image alias used to create the virtual machines."
  type        = string
  default     = "images:ubuntu/26.04/cloud"
}

variable "node_pools" {
  description = "VM node pools and their resource allocation."
  type = map(object({
    count  = number
    cpu    = number
    memory = string
    disk   = string
  }))

  default = {
    controlplane = {
      count  = 1
      cpu    = 2
      memory = "4GiB"
      disk   = "30GiB"
    }
    worker = {
      count  = 3
      cpu    = 4
      memory = "16GiB"
      disk   = "50GiB"
    }
  }

  validation {
    condition = alltrue([
      for pool in values(var.node_pools) :
      pool.count >= 0 &&
      pool.cpu >= 1 &&
      can(regex("^[1-9][0-9]*(MiB|GiB)$", pool.memory)) &&
      can(regex("^[1-9][0-9]*(MiB|GiB|TiB)$", pool.disk))
    ])
    error_message = "Each pool requires a non-negative count, at least one CPU, and valid memory/disk sizes."
  }
}

variable "ssh_public_key" {
  description = "SSH public key installed for the ubuntu user."
  type        = string
  sensitive   = true

  validation {
    condition     = can(regex("^(ssh-(rsa|ed25519)|ecdsa-sha2-nistp(256|384|521)) ", var.ssh_public_key))
    error_message = "ssh_public_key must be an SSH public key."
  }
}

variable "network_address" {
  description = "Network address and mask for the Incus network"
  type        = string
}