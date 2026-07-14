variable "ami_id" {
  type = string
  description = "AMI of the ec2 insance"
}

variable "instanace_type" {
  type = string
  description = "Instance Type of EC2"
  default = "t3.micro"
}

variable "avaiabilty_zone" {
  type = string
  description = "Under Which AZ Ec2 should be created"
}

variable "instance_tags" {
  type = map(string)
  description = "Ec2 Instance Tags"
  default = {}
}

variable "key_name" {
  type = string
  description = "Key Pair To used for SSH"
}

variable "instance_name" {
  type = string
  description = "Name of the EC2 Instance"
}

variable "sg_name" {
  type = string
  description = "Name of The Security Group"
}

variable "sg_description" {
  type = string
  description = "Descript of Security Group"
}

variable "sg_inbound_rules" {
  type = list(object({
    fromprot = number
    toport = number
    description = string
    protocal = string
    cidrblocks = list(string)
  }))

  default = [  
        {
        fromprot = 22
        toport = 22
        description= "Allow SSH Port From Internal Sources"
        protocal = "tcp"
        cidrblocks = ["172.31.0.0/16","192.168.0.0/16"]
        } 
    ]
}