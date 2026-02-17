
#########################################
### VPC & Subnet Variables | Defaults ###
#########################################

variable "aws_vpc_1_name" {}
variable "aws_vpc_1_cidr_block" {
    type = string
    default = "10.10.0.0/16"
    description = "Define the CIDR range for the VPC"
}


variable "aws_subnet_1_name" {}
variable "aws_subnet_1_cidr_block" {
    type = string
}
variable "aws_subnet_1_autoassign_ipv4" {}
variable "aws_subnet_2_name" {} 
variable "aws_subnet_2_cidr_block" {}
variable "aws_subnet_2_autoassign_ipv4" {}

####################################
### Internet Gateway | Defaults ###
####################################

variable "aws_igw_1_name" {}

### Route Table | Values ###

variable "aws_rt_destination_cidr_block" {}

#####################################
###### EC2 Instance | Defaults######
#####################################

### Key pair ###

variable "aws_ec2_key_pair_name" {}
variable "aws_ec2_key_pair_public_key" {}

### EC2 Instance ###

variable "aws_ec2_instance_type" {}
variable "aws_ec2_instance_name" {}



