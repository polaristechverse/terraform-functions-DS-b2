resource "aws_subnet" "demofunctionsPublicSubnets" {
  count             = length(var.public_subnet_cidr)
  vpc_id            = aws_vpc.demofunctionsvpc.id
  cidr_block        = element(var.public_subnet_cidr, count.index)
  availability_zone = element(var.az, count.index)
  tags = {
    "Name" = "${var.vpc_name}-Public-Subnet-${count.index + 1}"
  }
}

resource "aws_subnet" "demofunctionsPrivateSubnets" {
  count             = length(var.private_subnet_cidr)
  vpc_id            = aws_vpc.demofunctionsvpc.id
  cidr_block        = element(var.private_subnet_cidr, count.index)
  availability_zone = element(var.az, count.index)
  tags = {
    "Name" = "${var.vpc_name}-Private-Subnet-${count.index + 1}"
  }
}