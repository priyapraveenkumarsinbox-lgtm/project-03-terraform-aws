resource "aws_instance" "main" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  subnet_id              = var.subnet_id
  vpc_security_group_ids = [var.security_group_id]
  iam_instance_profile   = var.instance_profile_name

  user_data = <<-EOF
    #!/bin/bash
    apt-get update -y
    apt-get install -y nginx
    systemctl enable nginx
    systemctl start nginx
    echo "<h1>Project 03 - Terraform Deployment Successful</h1>" > /var/www/html/index.html
  EOF

  tags = {
    Name        = "${var.environment}-ec2"
    Environment = var.environment
  }
}
