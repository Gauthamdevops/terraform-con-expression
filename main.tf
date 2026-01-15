resource "aws_vpc" "prod_vpc" {
    cidr_block = var.vpc_cidr
    region = var.region[0]
    tags = {
      Name = local.vpc_name
      Environment = local.env
    }
}


resource "aws_subnet" "public-subnet1" {
    vpc_id = aws_vpc.prod_vpc.id
    cidr_block = var.pub_subnet1_cidr
    availability_zone = var.az_1[0]
    map_public_ip_on_launch = true
    tags = {
      Name = local.public_subnet1_name
      Environment = local.env
    }
  
}

resource "aws_subnet" "public-subnet2" {
    vpc_id = aws_vpc.prod_vpc.id
    cidr_block = var.pub_subnet2_cidr
    availability_zone = var.az_2[0]
    map_public_ip_on_launch = true
    tags = {
      Name = local.public_subnet2_name
      Environment = local.env
    }
  
}

resource "aws_subnet" "public-subnet3" {
    vpc_id = aws_vpc.prod_vpc.id
    cidr_block = var.pub_subnet3_cidr
    availability_zone = var.az_3[0]
    map_public_ip_on_launch = true
    tags = {
      Name = local.public_subnet3_name
      Environment = local.env
    }
  
}

resource "aws_subnet" "private-subnet1" {
    vpc_id = aws_vpc.prod_vpc.id
    cidr_block = var.pvt_subnet1_cidr
    availability_zone = var.az_1[0]
    tags = {
      Name = local.private_subnet1_name
      Environment = local.env
    }
  
}

resource "aws_subnet" "private-subnet2" {
    vpc_id = aws_vpc.prod_vpc.id
    cidr_block = var.pvt_subnet2_cidr
    availability_zone = var.az_2[0]
    tags = {
      Name = local.private_subnet2_name
      Environment = local.env
    }
  
}

resource "aws_subnet" "private-subnet3" {
    vpc_id = aws_vpc.prod_vpc.id
    cidr_block = var.pvt_subnet3_cidr
    availability_zone = var.az_3[0]
    tags = {
      Name = local.private_subnet3_name
      Environment = local.env
    }
  
}

resource "aws_internet_gateway" "prod-igw" {
    vpc_id = aws_vpc.prod_vpc.id
    tags = {
      Name = "${local.env}-igw"
    }
  
}

resource "aws_route_table" "public-rt" {
    vpc_id = aws_vpc.prod_vpc.id
    route {
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_internet_gateway.prod-igw.id
    }
    tags = {
      Name = "${local.env}-public-routetabel"
    }
}

resource "aws_route_table_association" "public-rt-assc" {
    route_table_id = aws_route_table.public-rt.id
    for_each = {
      subnet1 = aws_subnet.public-subnet1.id 
      subnet2 = aws_subnet.public-subnet2.id 
      subnet3 = aws_subnet.public-subnet3.id 
    }
    subnet_id = each.value
}

resource "aws_eip" "web-eip" {
    domain = "vpc"
    tags = {
      Name = "${local.env}-eip"
    }
  
}

resource "aws_nat_gateway" "prod-natgw"{
    allocation_id = aws_eip.web-eip.id
    subnet_id = aws_subnet.public-subnet1.id
    tags = {
      Name = "${local.env}-natgw"
    }
  
}

resource "aws_route_table" "private-rt" {
    vpc_id = aws_vpc.prod_vpc.id
    route {
        cidr_block = "0.0.0.0/0"
        nat_gateway_id = aws_nat_gateway.prod-natgw.id
    }
    tags = {
      Name = "${local.env}-private-routetabel"
    }
}

resource "aws_route_table_association" "private-rt-assc" {
    route_table_id = aws_route_table.private-rt.id
    for_each = {
      subnet1 = aws_subnet.private-subnet1.id 
      subnet2 = aws_subnet.private-subnet2.id 
      subnet3 = aws_subnet.private-subnet3.id 
    }
    subnet_id = each.value
}