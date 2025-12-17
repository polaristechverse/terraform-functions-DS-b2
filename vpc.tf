resource "aws_vpc" "demofunctionsvpc" {
  cidr_block           = var.vpc_cidr
  enable_dns_hostnames = true
  tags = {
    Name = var.vpc_name
  }
}

resource "aws_internet_gateway" "demofunctionsIGW" {
  vpc_id = aws_vpc.demofunctionsvpc.id
  tags = {
    "Name" = "${var.vpc_name}-IGW"
  }
}