output "public_subnet_id" {
  value = aws_subnet.demofunctionsPublicSubnets.*.id
}

output "public_subnet_id_1" {
  value = aws_subnet.demofunctionsPublicSubnets.0.id
}
output "public_subnet_id_2" {
  value = aws_subnet.demofunctionsPublicSubnets.1.id
}

output "public_subnet_id_3" {
  value = aws_subnet.demofunctionsPublicSubnets.1.id
}

output "instance_public_ip" {
  value = aws_instance.demofunctionPublicInstances.*.public_ip
}