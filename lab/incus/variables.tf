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
  validation {
    condition = (
      alltrue([for n in values(var.nodes) : contains(["control_plane", "worker"], n.role)]) &&
      length([for n in values(var.nodes) : n if n.role == "control_plane"]) == 1
    )
    error_message = "Each node role must be control_plane or worker, with exactly one control_plane."
  }
}

variable "ssh_user" {
  description = "Unix account for SSH access."
  type        = string
  default     = "ubuntu"
}

variable "ssh_public_key" {
  description = "SSH public key installed for the SSH user."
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