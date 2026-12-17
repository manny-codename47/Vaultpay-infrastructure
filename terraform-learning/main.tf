
# resource "aws_s3_bucket" "tf-learning-bucket" {
#   bucket = "${var.owner}-tf-learning-bucket"

#   tags = {
#     project = "terraform-learning"
#     owner   = var.owner
#   }
# }

# resource "aws_s3_bucket_versioning" "tf-learning-bucket-object" {
#   bucket = aws_s3_bucket.tf-learning-bucket.id
#   versioning_configuration {
#     status = "Enabled"
#   }
# }
############----------------TESTING FOR_EACH ON A SUBNET-------######################
#create a VPC with the specified CIDR block
resource "aws_vpc" "tf-learning-vpc" {
  cidr_block           = var.VPC_cidr_block
  enable_dns_support   = true
  enable_dns_hostnames = true
  tags = merge(local.common_tags, {
    Name = "${var.owner}-tf-learning-vpc"
  })
}
#create private and public subnets in the VPC
resource "aws_subnet" "private_subnet_1" {
  count = 3
#count = length(var.private_subnet_cidr_block)
  cidr_block = var.private_subnet_cidr_block[count.index]
  vpc_id     = aws_vpc.tf-learning-vpc.id
  region     = var.region
  availability_zone = data.aws_availability_zones.available.names[count.index]
  tags = merge(local.common_tags, {
    Name = "${var.owner}-tf-learning-private-subnet-${count.index + 1}"
  })
}


#####################################################################################
#create a common tag for all resources
locals {
  common_tags = {
    owner       = var.owner
    environment = var.environment
    deployment  = "terraform-learning"
    region      = data.aws_region.current.region
    Date        = timestamp()
  }
}



# #create a VPC with the specified CIDR block
# resource "aws_vpc" "tf-learning-vpc" {
#   cidr_block           = var.VPC_cidr_block
#   enable_dns_support   = true
#   enable_dns_hostnames = true
#   tags = merge(local.common_tags, {
#     Name = "${var.owner}-tf-learning-vpc"
#   })
# }
# #create private and public subnets in the VPC
# resource "aws_subnet" "private_subnet_1" {
#   cidr_block = var.private_subnet_cidr_block[0]
#   vpc_id     = aws_vpc.tf-learning-vpc.id
#   region     = var.region
#   availability_zone = data.aws_availability_zones.available.names[0]
#   tags = merge(local.common_tags, {
#     Name = "${var.owner}-tf-learning-private-subnet-1"
#   })
# }

# resource "aws_subnet" "public_subnet_1" {
#   cidr_block              = var.private_subnet_cidr_block[1]
#   vpc_id                  = aws_vpc.tf-learning-vpc.id
#   region                  = var.region
#   availability_zone = data.aws_availability_zones.available.names[1]
#   map_public_ip_on_launch = false 
#   tags =merge(local.common_tags, {
#     Name        = "${var.owner}-tf-learning-public-subnet-1"
#   })
# }
 
# #create route table for the VPC
# resource "aws_route_table" "tf-learning_main_route-table" {
#   vpc_id = aws_vpc.tf-learning-vpc.id
#   tags = merge(local.common_tags, {
#     Name = "${var.owner}-tf-learning-main-route-table"
#   })
# }

# #create public route table for the VPC
# resource "aws_route_table" "tf-learning-public-route-table" {
#   vpc_id = aws_vpc.tf-learning-vpc.id
#   tags = merge(local.common_tags, {
#     Name        = "${var.owner}-tf-learning-public-route-table"
#   })
# }

# #Associate the route table with the public subnet
# # resource "aws_route_table_association" "tf-learning-route-table-association" {
# #   subnet_id      = aws_subnet.public_subnet_1.id
# #   route_table_id = aws_route_table.tf-learning_main_route-table.id
# #}
# #Associate the route table with the private subnet

# resource "aws_route_table_association" "tf-learning-private-route-table-association" {
#   subnet_id      = aws_subnet.private_subnet_1.id
#   route_table_id = aws_route_table.tf-learning_main_route-table.id
# }

# #associate the public route table with the public subnet
# resource "aws_route_table_association" "tf-learning-public-route-table-association" {
#   subnet_id      = aws_subnet.public_subnet_1.id
#   route_table_id = aws_route_table.tf-learning-public-route-table.id
# }

# #create an internet gateway for the VPC
# resource "aws_internet_gateway" "tf-learning-internet-gateway" {
#   vpc_id = aws_vpc.tf-learning-vpc.id
#   tags = merge(local.common_tags, {
#     Name = "${var.owner}-tf-learning-internet-gateway"
#   })
# }
# #associate the internet gateway with the route table
# resource "aws_route" "tf-learning-route" {
#   route_table_id         = aws_route_table.tf-learning-public-route-table.id
#   destination_cidr_block = "0.0.0.0/0"
#   gateway_id             = aws_internet_gateway.tf-learning-internet-gateway.id
# }
# #create a security group for the VPC
# resource "aws_security_group" "tf-learning-security-group" {
#   name        = "${var.owner}-tf-learning-security-group"
#   description = "Security group for the VPC"
#   vpc_id      = aws_vpc.tf-learning-vpc.id



#   ingress {
#     from_port   = 22
#     to_port     = 22
#     protocol    = "tcp"
#     cidr_blocks = ["0.0.0.0/0"]
#   }
#   ingress {
#     from_port   = 80
#     to_port     = 80
#     protocol    = "tcp"
#     cidr_blocks = ["0.0.0.0/0"]
#   }
#   ingress {
#     from_port   = 443
#     to_port     = 443
#     protocol    = "tcp"
#     cidr_blocks = ["0.0.0.0/0"]
#   }

#   egress {
#     from_port   = 0
#     to_port     = 0
#     protocol    = "-1"
#     cidr_blocks = ["0.0.0.0/0"]
#   }
#   tags = merge(local.common_tags, {
#     Name        = "${var.owner}-tf-learning-security-group"
#   })
# }
