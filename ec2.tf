# resource "aws_security_group" "web_sg" {
#   name        = "web-sg"
#   description = "Allow HTTP and SSH"
#   vpc_id      = aws_vpc.prod_vpc.id

#   ingress {
#     description = "HTTP"
#     from_port   = 80
#     to_port     = 80
#     protocol    = "tcp"
#     cidr_blocks = ["0.0.0.0/0"]
#   }

#   ingress {
#     description = "SSH"
#     from_port   = 22
#     to_port     = 22
#     protocol    = "tcp"
#     cidr_blocks = ["0.0.0.0/0"]
#   }

#   egress {
#     from_port   = 0
#     to_port     = 0
#     protocol    = "-1"
#     cidr_blocks = ["0.0.0.0/0"]
#   }

#   tags = {
#     Name = "${local.env}-web-sg"
#     Environment = local.env
#   }
# }

resource "aws_instance" "web-server" {
    ami = var.ami_id
    count = var.instance-count
    # instance_type = var.instance-type[0]

    instance_type = local.env == "dev" ? "t2.micro" : "t3.micro"  // Conditional Expression Example
    subnet_id = aws_subnet.public-subnet1.id
    key_name = var.ec2_key_pair
    security_groups = [aws_security_group.ingress_rule_sg.id]
    tags = {
      Name = "${local.env}-web-server"
      Environment = local.env
    }
}

resource "aws_security_group" "ingress_rule_sg" {
  name        = "web-sg"
  description = "Allow HTTP and SSH"
  vpc_id      = aws_vpc.prod_vpc.id

  dynamic "ingress" {
    for_each = var.ingress_rule
    content {
        description = ingress.value.description
        from_port   = ingress.value.from_port
        to_port     = ingress.value.to_port
        protocol    = ingress.value.protocol
        cidr_blocks = ingress.value.cidr_blocks
    }
  
  }

    egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${local.env}-web-sg"
    Environment = local.env
  }
  
}

