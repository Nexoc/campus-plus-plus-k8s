variable "proxmox_endpoint" {
  description = "HTTPS base URL of the Proxmox API."
  type        = string
}

variable "proxmox_insecure" {
  description = "Allow the self-signed HTTPS certificate in the local test lab."
  type        = bool
  default     = false
}

variable "proxmox_node" {
  description = "Proxmox node name."
  type        = string
  default     = "proxmox"
}

variable "image_datastore" {
  description = "Datastore with Import content enabled."
  type        = string
  default     = "local"
}

variable "vm_datastore" {
  description = "Datastore for the operating system and cloud-init disks."
  type        = string
  default     = "local-lvm"
}

variable "vm_bridge" {
  description = "Bridge connected to the home lab network."
  type        = string
  default     = "vmbr0"
}

variable "dev_vm_id" {
  description = "Available Proxmox ID for the dev VM."
  type        = number
  default     = 106
}

variable "dev_cidr" {
  description = "Reserved IPv4 address and prefix for the dev VM."
  type        = string

  validation {
    condition     = can(cidrnetmask(var.dev_cidr))
    error_message = "Use an IPv4 CIDR such as 192.0.2.106/24."
  }
}

variable "dev_gateway" {
  description = "IPv4 default gateway for the dev VM."
  type        = string
}

variable "dev_dns" {
  description = "DNS server reachable from the dev VM."
  type        = string
}

variable "gw_vm_id" {
  description = "Available Proxmox ID for the Ansible control node."
  type        = number
  default     = 110
}

variable "gw_cidr" {
  description = "Reserved IPv4 address and prefix for the Ansible control node."
  type        = string

  validation {
    condition     = can(cidrnetmask(var.gw_cidr))
    error_message = "Use an IPv4 CIDR such as 192.0.2.110/24."
  }
}

variable "db_vm_id" {
  description = "Available Proxmox ID for the database VM."
  type        = number
  default     = 104
}

variable "db_cidr" {
  description = "Reserved IPv4 address and prefix for the database VM."
  type        = string

  validation {
    condition     = can(cidrnetmask(var.db_cidr))
    error_message = "Use an IPv4 CIDR such as 192.0.2.104/24."
  }
}

variable "ssh_public_key" {
  description = "OpenSSH public key for the nexoc user."
  type        = string

  validation {
    condition     = can(regex("^(ssh-ed25519|ssh-rsa|ecdsa-sha2-nistp[0-9]+) [A-Za-z0-9+/=]+( .*)?$", trimspace(var.ssh_public_key)))
    error_message = "Provide an OpenSSH public key."
  }
}
