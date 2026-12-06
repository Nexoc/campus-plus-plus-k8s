terraform {
  required_version = ">= 1.5"

  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "0.115.0"
    }
  }
}

provider "proxmox" {
  endpoint = var.proxmox_endpoint
  insecure = var.proxmox_insecure
}

locals {
  image_filename = "debian-13-generic-amd64-20261130-2678.qcow2"
}

resource "proxmox_download_file" "debian" {
  content_type       = "import"
  datastore_id       = var.image_datastore
  node_name          = var.proxmox_node
  url                = "https://cdimage.debian.org/images/cloud/trixie/20261130-2678/${local.image_filename}"
  file_name          = local.image_filename
  checksum           = "34df5beb4e112480ee30c205083cc0890ca2b9f27471b15dcf183799c3c5a547ce0b5fa75fcf1447a353ba077a9da1fee2820ef147027a977c57ffc3f8fe7af0"
  checksum_algorithm = "sha512"
}

resource "proxmox_virtual_environment_vm" "dev" {
  name            = "s6-dev"
  node_name       = var.proxmox_node
  vm_id           = var.dev_vm_id
  started         = true
  on_boot         = false
  stop_on_destroy = true
  boot_order      = ["scsi0"]
  scsi_hardware   = "virtio-scsi-single"

  cpu {
    cores = 2
    type  = "x86-64-v2-AES"
  }

  memory {
    dedicated = 4096
  }

  disk {
    datastore_id = var.vm_datastore
    import_from  = proxmox_download_file.debian.id
    interface    = "scsi0"
    size         = 32
    iothread     = true
  }

  initialization {
    datastore_id = var.vm_datastore

    dns {
      servers = [var.dev_dns]
    }

    ip_config {
      ipv4 {
        address = var.dev_cidr
        gateway = var.dev_gateway
      }
    }

    user_account {
      username = "nexoc"
      keys     = [trimspace(var.ssh_public_key)]
    }
  }

  network_device {
    bridge   = var.vm_bridge
    model    = "virtio"
    firewall = true
  }

  operating_system {
    type = "l26"
  }
}
