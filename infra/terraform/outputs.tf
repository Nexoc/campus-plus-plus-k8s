output "dev_vm_id" {
  description = "ID of s6-dev in Proxmox."
  value       = proxmox_virtual_environment_vm.dev.vm_id
}

output "dev_ipv4" {
  description = "IPv4 address of s6-dev for SSH and the Ansible inventory."
  value       = split("/", var.dev_cidr)[0]
}

output "gw_vm_id" {
  description = "ID of the Ansible control node in Proxmox."
  value       = proxmox_virtual_environment_vm.gw.vm_id
}

output "gw_ipv4" {
  description = "IPv4 address of the Ansible control node for SSH."
  value       = split("/", var.gw_cidr)[0]
}

output "db_vm_id" {
  description = "ID of s4-db in Proxmox."
  value       = proxmox_virtual_environment_vm.db.vm_id
}

output "db_ipv4" {
  description = "IPv4 address of s4-db for SSH and the Ansible inventory."
  value       = split("/", var.db_cidr)[0]
}
