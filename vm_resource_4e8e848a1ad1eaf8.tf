# Terraform configuration for a virtual machine

terraform {
  required_providers {
    # Example provider - in real usage you would specify the actual provider
    # like aws, azurerm, google, etc.
  }
}

# Virtual Machine resource
resource "example_vm" "main" {
  name         = "my-vm-instance"
  size         = "standard"
  image        = "ubuntu-20.04"
  location     = "us-central1"
  machine_type = "e2-medium"

  network_interface {
    network = "default"
  }

  disk {
    type    = "pd-standard"
    size    = 20
    boot    = true
    auto_delete = true
  }

  metadata = {
    ssh-keys = "user:ssh-rsa AAAAB3NzaC1yc2E... user@example.com"
  }

  tags = ["web-server", "terraform-created"]

  # Add your authentication and other configurations here
}