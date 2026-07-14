# Ec2 Module that create ec2 instance & security Group
### Input Vars
- ami_id (Mandatory)
- instanace_type (Optional default t3.micro)
- avaiabilty_zone (Mandatory)
- instance_tags (Mandatory)
- key_name (Mandatory)
- instance_name (Mandatory)
- sg_name
- sg_description
- sg_inbound_rules 

### Output Vars
- instance_id (Ec2 Instance Id)
- instance_private_ip
- sg_id(Seurity Group Id)
# Resources
- Ec2Insance
- SecurityGroup
