
# EC2 Instance
resource "aws_instance" "my_instance" {
  ami           = "ami-087d1c9a513324697"
  instance_type = "t3.micro"
  key_name      = "my-ubuntu-key"   # <-- Use the exact key name from AWS
  subnet_id     = "subnet-0ae958ff98da598e0"
  vpc_security_group_ids = ["sg-037caf9987f2a5a19"]

  user_data = <<-EOT
    #!/bin/bash
    apt update -y
    apt install nginx -y
    systemctl enable nginx
    systemctl start nginx
    echo "<h1>Welcome Sanika! Terraform deployment successful 🚀</h1>" > /var/www/html/index.nginx-debian.html
  EOT

  tags = {
    Name = "Ubuntu-Nginx-Server"
  }
}



