resource "aws_instance" "app" {
  ami           = "ami-0c02fb55956c7d316"
  instance_type = "t3.micro"

  subnet_id              = var.private_subnets[0]
  vpc_security_group_ids = [var.ec2_sg_id]

  iam_instance_profile = aws_iam_instance_profile.profile.name

  user_data = <<EOF
#!/bin/bash
yum install -y httpd
systemctl start httpd
echo "Secure App Running" > /var/www/html/index.html
EOF
}

resource "aws_iam_instance_profile" "profile" {
  role = var.iam_role_arn
}

output "app_url" {
  value = aws_instance.app.public_ip
}
