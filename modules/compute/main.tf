resource "aws_security_group" "web" {
  name        = "${var.environment}-web-sg"
  description = "Security group for web server"
  vpc_id      = var.vpc_id

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.ssh_cidr]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.environment}-web-sg"
  }
}
resource "aws_instance" "main" {
  ami                    = var.ami_id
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
instance_type          = var.instance_type
  subnet_id              = var.subnet_id
  vpc_security_group_ids  = [aws_security_group.web.id]
  iam_instance_profile    = var.instance_profile_name
}

