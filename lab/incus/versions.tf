terraform {
  required_version = ">= 1.6.0"

  required_providers {
    local = {
      source  = "opentofu/local"
      version = "~> 2.9"
    }
    incus = {
      source  = "lxc/incus"
      version = "~> 1.2"
    }
  }
}

provider "incus" {}
