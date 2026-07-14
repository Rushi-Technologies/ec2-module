resource "aws_instance" "main" {
  ami = var.ami_id
  instance_type = var.instanace_type
  availability_zone = var.avaiabilty_zone
  tags = merge(var.instance_tags,{"Name": var.instance_name})
  key_name = var.key_name
  vpc_security_group_ids = [aws_security_group.main.id]
}

resource "aws_security_group" "main" {
  name = var.sg_name
  description = var.sg_description
  egress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Allow traffic to all ports and all destinations"
  }
  
  dynamic "ingress" {
     for_each = var.sg_inbound_rules
     content {
       from_port = ingress.value.fromprot
       to_port = ingress.value.toport
       description = ingress.value.description
       protocol = ingress.value.protocal
       cidr_blocks = ingress.value.cidrblocks
     }
   }

}