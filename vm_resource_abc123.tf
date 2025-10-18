# Terraform configuration for a virtual machine

terraform {
  required_providers {
    # Example provider - in real usage, you would specify your cloud provider
    # such as aws, azurerm, google, etc.
  }
}

# Example virtual machine resource (using a generic example)
# In real usage, this would be specific to your cloud provider
resource "null_resource" "virtual_machine" {
  # This is a placeholder resource
  # Replace with actual VM resource like aws_instance, azurerm_virtual_machine, etc.
  triggers = {
    always_run = "${timestamp()}"
  }

  # Example of what a real VM might look like (uncomment and modify as needed):
  # resource "aws_instance" "web" {
  #   ami           = "ami-0c55b159cbfafe1d0"  # Amazon Linux 2 AMI (us-east-1)
  #   instance_type = "t2.micro"
  #
  #   tags = {
  #     Name = "ExampleInstance"
  #   }
  # }
}

# Output the VM details (example)
output "vm_id" {
  description = "ID of the created VM"
  value       = "null_resource.virtual_machine.id"
}