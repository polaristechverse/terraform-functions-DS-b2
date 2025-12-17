resource "aws_ebs_volume" "demofunctionstorage" {
  count             = var.env == "Dev" ? 2 : 3
  availability_zone = element(var.az, count.index)
  size              = 2
  type              = "gp2"
  tags = {
    "Name" = "${var.vpc_name}-Ebs-${count.index + 1}"
  }
}
