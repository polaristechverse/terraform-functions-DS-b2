resource "aws_volume_attachment" "demofunctionebsattach" {
  count       = var.env == "Dev" ? 2 : 3
  volume_id   = element(aws_ebs_volume.demofunctionstorage.*.id, count.index)
  instance_id = element(aws_instance.demofunctionPublicInstances.*.id, count.index)
  device_name = "/dev/sdh"

}