output "instance_id" {
  value = aws_instance.main.id
}

output "instance_private_ip" {
  value = aws_instance.main.private_ip
}

output "sg_id" {
  value = aws_security_group.main.id
}