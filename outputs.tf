output "vm_names" {
  value = {
    for instance in yandex_compute_instance.vm :
    instance.name => {
      id          = instance.id
      name        = instance.name
      internal_ip = instance.network_interface.0.ip_address
      external_ip = instance.network_interface.0.nat_ip_address
      fqdn        = instance.fqdn
    }
  }
  description = "Web instances information"

  depends_on = [yandex_compute_instance.vm]
}

output "db_instances" {
  value = {
    for instance_name, instance in yandex_compute_instance.db :
    instance_name => {
      id          = instance.id
      name        = instance.name
      internal_ip = instance.network_interface.0.ip_address
      external_ip = instance.network_interface.0.nat_ip_address
      fqdn        = instance.fqdn
      cpu         = instance.resources[0].cores
      ram         = instance.resources[0].memory
    }
  }
  description = "Database instances information"

  depends_on = [yandex_compute_instance.db]
}

output "ansible_inventory_content" {
  value = data.template_file.ansible_inventory.rendered
  description = "Content of generated Ansible inventory"
}