# Terraform configuration for a virtual machine

terraform {
  required_providers {
    # Example using AWS provider - you can change this based on your infrastructure
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# Define a virtual machine (AWS EC2 instance example)
resource "aws_instance" "vm" {
  ami           = "ami-0c55b159cbfafe1d0"  # Amazon Linux 2 AMI (us-east-1)
  instance_type = "t2.micro"               # Free tier eligible instance type
  
  tags = {
    Name = "example-vm"
  }
}

# Output the instance ID
output "instance_id" {
  value = aws_instance.vm.id
}

# Output the public IP address
output "public_ip" {
  value = aws_instance.vm.public_ip
}
