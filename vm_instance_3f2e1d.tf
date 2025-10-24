# Terraform configuration for a virtual machine

terraform {
  required_providers {
    # Example provider - in real usage, you would specify your cloud provider
    # like aws, azure, google, etc.
  }
}

# Virtual Machine resource (example using AWS EC2)
resource "aws_instance" "vm" {
  ami           = "ami-0c55b159cbfafe1d0"  # Amazon Linux 2 AMI (us-east-1)
  instance_type = "t2.micro"
  
  tags = {
    Name = "example-vm"
  }

  # Optional: Add key pair for SSH access
  # key_name = "my-key-pair"

  # Optional: Configure security group
  # vpc_security_group_ids = ["sg-12345678"]

  # Optional: Add user data script
  # user_data = base64encode <<-EOF
  # #!/bin/bash
  # echo "Hello, Terraform!" > /home/ec2-user/message.txt
  # EOF
}

# Output the instance ID
output "instance_id" {
  value = aws_instance.vm.id
}

# Output the public IP
output "public_ip" {
  value = aws_instance.vm.public_ip
}