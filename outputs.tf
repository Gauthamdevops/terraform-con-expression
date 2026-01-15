output "vpc-id" {
    description = "Display VPC ID"
    value = aws_vpc.prod_vpc.id
  
}

output "sg-id" {
    description = "security group id"
    value = aws_security_group.ingress_rule_sg.id
  
}

output "ec-id" {
    description = "ec2 server id"
    value = aws_instance.web-server.*.id
  
}

output "nat-gw-eip" {
    description = "Elastic IP of the Nat Gateway"
    value = aws_eip.web-eip.public_ip
  
}

