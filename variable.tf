variable "environment" {
    description = "environment for the infra"
    type = string

}

variable "region" {
    description = "region for deploying infra"
    type = list(string)
    default = ["us-east-1", "us-west-1", "ap-south-1"]
  
}

variable "vpc_name" {
    description = "VPC Name"
    type = string
    default = "web-vpc"
}

variable "vpc_cidr" {
    description = "cidr range for the VPC"
    type = string

}

variable "public_subnet1" {
    description = "Public Subnet1 details"
    type = string
    default = "public-subnet1"
}

variable "pub_subnet1_cidr" {
    description = "enter the CIDR range for public subnet"
    type = string
}

variable "public_subnet2" {
    description = "Public Subnet1 details-1"
    type = string
    default = "public-subnet2"

}

variable "pub_subnet2_cidr" {
    description = "enter the CIDR range for public subnet-2"
    type = string
}

variable "public_subnet3" {
    description = "Public Subnet1 details"
    type = string
    default = "public-subnet3"
}

variable "pub_subnet3_cidr" {
    description = "enter the CIDR range for private subnet-3"
    type = string
}

variable "private_subnet1" {
    description = "private Subnet1 details"
    type = string
    default = "private-subnet1"
}

variable "pvt_subnet1_cidr" {
    description = "enter the CIDR range for private subnet-1"
    type = string
}

variable "private_subnet2" {
    description = "Private Subnet-2 details"
    type = string
    default = "private-subnet2"
}

variable "pvt_subnet2_cidr" {
    description = "enter the CIDR range for private subnet-2"
    type = string
}


variable "private_subnet3" {
    description = "Public Subnet-3 details"
    type = string
    default = "private-subnet3"
}

variable "pvt_subnet3_cidr" {
    description = "enter the CIDR range for private subnet-3"
    type = string
}

variable "az_1" {
    description = "Availability Zone-1"
    type = list(string)
    default = ["us-east-1a", "us-west-1a", "ap-south-1a"]
  
}

variable "az_2" {
    description = "Availability Zone-2"
    type = list(string)
    default = ["us-east-1b", "us-west-1b", "ap-south-1b"]
  
}

variable "az_3" {
    description = "Availability Zone-3"
    type = list(string)
    default = ["us-east-1c", "us-west-1c", "ap-south-1c"]
  
}

variable "ami_id" {
    description = "AMI id for the EC2"
    type = string
  
}

variable "instance-type" {
    description = "VM type for the EC2"
    type = list(string)
    default = [ "t2.micro", "t3.micro", "t2.medium", "t3.medium" ]
  
}

variable "ec2_key_pair" {
    description = "Key-Pair for EC2 Server"
    type = string
    default = ""
}

variable "instance-count" {
    description = "Number of instances to be created"
    type = number

}

variable "ingress_rule" {
    description = "list of ingress rule for the SG"
    type = list(object({
      from_port = number
      to_port = number
      protocol = string
      cidr_blocks = list(string)
      description = string 
    }))
    default = [ {
      from_port = 80
      to_port = 80
      protocol = "tcp"
      cidr_blocks = [ "0.0.0.0/0" ]
      description = "Dynamic Expression example SG HTTP"
    },

    {
      from_port = 22
      to_port = 22
      protocol = "tcp"
      cidr_blocks = [ "0.0.0.0/0" ]
      description = "Dynamic Expression example SG SSH"
    }
     ]
}