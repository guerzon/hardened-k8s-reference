variable "image" {
  description = "Incus image alias used to create the virtual machines."
  type        = string
  default     = "images:ubuntu/26.04/cloud"
}

variable "nodes" {
  type = map(object({
    role   = string # "control_plane" or "worker"
    cpu    = number
    memory = string
    disk   = string
    ip     = string
  }))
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