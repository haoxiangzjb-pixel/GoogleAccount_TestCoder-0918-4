resource "aws_instance" "web_server" {
  ami           = "ami-0c55b159cbfafe1d0"  # Amazon Linux 2 AMI
  instance_type = "t3.micro"
  
  tags = {
    Name = "web-server"
    Environment = "dev"
  }
  
  vpc_security_group_ids = ["sg-12345678"]
  key_name               = "my-key-pair"
  
  user_data = <<-EOF
              #!/bin/bash
              yum update -y
              yum install -y httpd
              systemctl start httpd
              systemctl enable httpd
              echo "<h1>Deployed via Terraform!</h1>" > /var/www/html/index.html
              EOF
}