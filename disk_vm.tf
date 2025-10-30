resource "yandex_compute_disk" "storage_disk" {
  count  = 3
  name   = "storage-disk-${tostring(count.index + 1)}"
  type   = var.vms_settings.disktype
  zone   = var.default_zone
  size   = 1
}

resource "yandex_compute_instance" "storage" {  
  name        = "storage"
  platform_id = var.vms_settings.platform_id
   
  dynamic "secondary_disk" {
    for_each = { for s in yandex_compute_disk.storage_disk[*]: s.name=> s }
    content {
        disk_id = secondary_disk.value.id
    }
  }
   

  resources {
    cores  = var.vms_settings.resources.cpu
    memory = var.vms_settings.resources.ram
    core_fraction = 20 
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu.image_id
      type = var.vms_settings.disktype
      size = var.vms_settings.disksize
    }   
  }

  metadata = local.ssh_pub

  scheduling_policy { preemptible = true }

  network_interface { 
    subnet_id = yandex_vpc_subnet.develop.id
    nat       = true
  }
  allow_stopping_for_update = true
}