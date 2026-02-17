#####################
### Create a VPC ###
#####################

resource "aws_vpc" "vpc_1" {
  cidr_block = var.aws_vpc_1_cidr_block

  tags = {
    Name = var.aws_vpc_1_name
  }
}

#############################################
### Create Subnets (Subnet_1 & Subnet_2) ###
#############################################

resource "aws_subnet" "subnet_1" {
  vpc_id                  = aws_vpc.vpc_1.id
  cidr_block              = var.aws_subnet_1_cidr_block
  map_public_ip_on_launch = var.aws_subnet_1_autoassign_ipv4

  tags = {
    Name = var.aws_subnet_1_name
  }
}

resource "aws_subnet" "subnet_2" {
  vpc_id                  = aws_vpc.vpc_1.id
  cidr_block              = var.aws_subnet_2_cidr_block
  map_public_ip_on_launch = var.aws_subnet_2_autoassign_ipv4

  tags = {
    Name  = var.aws_subnet_2_name
  }
}

#########################
### Internet Gateway ###
#########################

resource "aws_internet_gateway" "igw_1" {
  vpc_id = aws_vpc.vpc_1.id

  tags = {
    Name = var.aws_igw_1_name
  }
}

#################################
### Route Table Inbound Rules ###
#################################

resource "aws_route" "default_rule" {
  route_table_id              = aws_vpc.vpc_1.main_route_table_id
  destination_cidr_block      = var.aws_rt_destination_cidr_block
  gateway_id                  = aws_internet_gateway.igw_1.id
}


