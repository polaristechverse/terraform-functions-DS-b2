resource "aws_instance" "demofunctionPublicInstances" {
  count                       = var.env == "Dev" ? 2 : 3
  ami                         = var.ami
  key_name                    = var.key_name
  instance_type               = var.instance_type
  subnet_id                   = element(aws_subnet.demofunctionsPublicSubnets.*.id, count.index)
  vpc_security_group_ids      = [aws_security_group.demofunctionssg.id]
  associate_public_ip_address = true
  tags = {
    "Name" = "${var.vpc_name}-server-${count.index + 1}"
    "env"  = "${var.env}"
  }
  user_data = <<EOF
#!/bin/bash
apt update -y
apt install nginx -y
service nginx start
echo "*************************************************************" 
echo "<h1><center>Web-Server-${count.index + 1}</center></h1>" >> /var/www/html/index.nginx-debian.html
EOF
}
