resource "proxmox_virtual_environment_vm" "db" {
  name            = "s4-db"
  node_name       = var.proxmox_node
  vm_id           = var.db_vm_id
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
    dedicated = 2048
  }

  disk {
    datastore_id = var.vm_datastore
    import_from  = proxmox_download_file.debian.id
    interface    = "scsi0"
    size         = 16
    iothread     = true
  }

  initialization {
    datastore_id = var.vm_datastore

    dns {
      servers = [var.dev_dns]
    }

    ip_config {
      ipv4 {
        address = var.db_cidr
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
