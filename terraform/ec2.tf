# Find a recent Amazon Linux 2023 AMI
data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-x86_64"]
  }
}

# EC2 security group: accept traffic only from the ALB
resource "aws_security_group" "ec2_sg" {
  name        = "aws-3tier-ec2-sg"
  description = "Allow HTTP traffic from the ALB"
  vpc_id      = aws_vpc.main.id

  ingress {
    from_port       = 80
    to_port         = 80
    protocol        = "tcp"
    security_groups = [aws_security_group.alb_sg.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "aws-3tier-ec2-sg"
  }
}

# Two EC2 instances across private subnets
resource "aws_instance" "app" {
  count         = 2
  ami           = data.aws_ami.amazon_linux.id
  instance_type = "t3.micro"

  subnet_id = [
    aws_subnet.private_1.id,
    aws_subnet.private_2.id
  ][count.index]

  vpc_security_group_ids = [aws_security_group.ec2_sg.id]

  associate_public_ip_address = false

  # Simple demo web server
  user_data = <<-EOF
    #!/bin/bash
    mkdir -p /opt/demo
    echo "Hello from AWS 3-Tier Application Server" > /opt/demo/index.html

    cat > /etc/systemd/system/demo-web.service <<'SERVICE'
    [Unit]
    Description=Demo Web Server
    After=network.target

    [Service]
    ExecStart=/usr/bin/python3 -m http.server 80 --directory /opt/demo
    Restart=always

    [Install]
    WantedBy=multi-user.target
    SERVICE

    systemctl daemon-reload
    systemctl enable --now demo-web.service
  EOF

  tags = {
    Name = "aws-3tier-app-${count.index + 1}"
  }
}

# Register EC2 instances with the ALB target group
resource "aws_lb_target_group_attachment" "app" {
  count            = 2
  target_group_arn = aws_lb_target_group.app.arn
  target_id        = aws_instance.app[count.index].id
  port             = 80
}
