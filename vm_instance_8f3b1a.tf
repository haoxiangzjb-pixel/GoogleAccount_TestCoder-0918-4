# Terraform configuration for a virtual machine

terraform {
  required_providers {
    # Example provider - this would need to be configured based on your cloud provider
    # For example, aws, azurerm, google, etc.
  }
}

# Example virtual machine resource (using AWS as an example)
resource "aws_instance" "example_vm" {
  ami           = "ami-0c55b159cbfafe1d0" # Amazon Linux 2 AMI
  instance_type = "t2.micro"
  
  tags = {
    Name = "example-vm"
  }
}

# Example with variables for flexibility
variable "instance_type" {
  description = "The type of instance to provision"
  type        = string
  default     = "t2.micro"
}

variable "vm_name" {
  description = "The name to assign to the virtual machine"
  type        = string
  default     = "example-vm"
}

# Parameterized resource
resource "aws_instance" "parameterized_vm" {
  ami           = "ami-0c55b159cbfafe1d0"
  instance_type = var.instance_type
  
  tags = {
    Name = var.vm_name
  }
}