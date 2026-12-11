output "summary" {
  description = "Names and IPv4 address of the provisioned virtual machines."
  value = {
    for name, instance in incus_instance.nodes :
    name => {
      name         = instance.name
      ipv4_address = instance.ipv4_address
    }
  }
}
