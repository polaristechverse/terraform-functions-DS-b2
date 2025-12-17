resource "aws_route_table" "demofunctionsPublicRoute" {
  vpc_id = aws_vpc.demofunctionsvpc.id
  tags = {
    "Name" = "${var.vpc_name}-PublicRoute"
  }
  route {
    gateway_id = aws_internet_gateway.demofunctionsIGW.id
    cidr_block = "0.0.0.0/0"
  }
}

resource "aws_route_table" "demofunctionsPrivateRoute" {
  vpc_id = aws_vpc.demofunctionsvpc.id
  tags = {
    "Name" = "${var.vpc_name}-PrivateRoute"
  }
}

resource "aws_route_table_association" "demofunctionsPublicRouteAssociation" {
  count          = length(var.public_subnet_cidr)
  route_table_id = aws_route_table.demofunctionsPublicRoute.id
  subnet_id      = element(aws_subnet.demofunctionsPublicSubnets.*.id, count.index)
}

resource "aws_route_table_association" "demofunctionsPrivateRouteAssociation" {
  count          = length(var.public_subnet_cidr)
  route_table_id = aws_route_table.demofunctionsPrivateRoute.id
  subnet_id      = element(aws_subnet.demofunctionsPrivateSubnets.*.id, count.index)
}
