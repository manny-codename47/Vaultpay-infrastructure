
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
#create a VPC with the specified CIDR block
resource "aws_vpc" "tf-learning-vpc" {
  cidr_block           = var.VPC_cidr_block
  enable_dns_support   = true
  enable_dns_hostnames = true
  tags = {
    Name        = "${var.owner}-tf-learning-vpc"
    environment = var.environment
    deployment  = "terraform-learning"
  }
}
#create private and public subnets in the VPC
resource "aws_subnet" "private_subnet_1" {
  cidr_block = var.private_subnet_cidr_block[0]
  vpc_id     = aws_vpc.tf-learning-vpc.id
  region     = var.region
  tags = {
    Name        = "${var.owner}-tf-learning-private-subnet-1"
    environment = var.environment
    deployment  = "terraform-learning"
  }
}

resource "aws_subnet" "public_subnet_1" {
  cidr_block              = var.private_subnet_cidr_block[1]
  vpc_id                  = aws_vpc.tf-learning-vpc.id
  region                  = var.region
  map_public_ip_on_launch = true
  tags = {
    Name        = "${var.owner}-tf-learning-public-subnet-1"
    environment = var.environment
    deployment  = "terraform-learning"
  }
}

#create route table for the VPC
resource "aws_route_table" "tf-learning-route-table" {
  vpc_id = aws_vpc.tf-learning-vpc.id
  tags = {
    Name        = "${var.owner}-tf-learning-main-route-table"
    environment = var.environment
    deployment  = "terraform-learning"
  }
}

#create public route table for the VPC
resource "aws_route_table" "tf-learning-public-route-table" {
  vpc_id = aws_vpc.tf-learning-vpc.id
  tags = {
    Name        = "${var.owner}-tf-learning-public-route-table"
    environment = var.environment
    deployment  = "terraform-learning"
  }
}


#Associate the route table with the public subnet
resource "aws_route_table_association" "tf-learning-route-table-association" {
  subnet_id      = aws_subnet.public_subnet_1.id
  route_table_id = aws_route_table.tf-learning-route-table.id
}
#Associate the route table with the private subnet
resource "aws_route_table_association" "tf-learning-private-route-table-association" {
  subnet_id      = aws_subnet.private_subnet_1.id
  route_table_id = aws_route_table.tf-learning-route-table.id
}
#associate the public route table with the public subnet
resource "aws_route_table_association" "tf-learning-public-route-table-association" {
  subnet_id      = aws_subnet.public_subnet_1.id
  route_table_id = aws_route_table.tf-learning-public-route-table.id
}

#create an internet gateway for the VPC
resource "aws_internet_gateway" "tf-learning-internet-gateway" {
  vpc_id = aws_vpc.tf-learning-vpc.id
  tags = {
    Name        = "${var.owner}-tf-learning-internet-gateway"
    environment = var.environment
    deployment  = "terraform-learning"
  }
}
#associate the internet gateway with the route table
resource "aws_route" "tf-learning-route" {
  route_table_id         = aws_route_table.tf-learning-public-route-table.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.tf-learning-internet-gateway.id
}
#create a security group for the VPC
resource "aws_security_group" "tf-learning-security-group" {
  name        = "${var.owner}-tf-learning-security-group"
  description = "Security group for the VPC"
  vpc_id      = aws_vpc.tf-learning-vpc.id
  tags = {
    Name        = "${var.owner}-tf-learning-security-group"
    environment = var.environment
    deployment  = "terraform-learning"
  }


ingress {
  from_port   = 22
  to_port     = 22
  protocol    = "tcp"
  cidr_blocks = ["0.0.0.0/0"]
}
ingress {
  from_port   = 80
  to_port     = 80
  protocol    = "tcp"
  cidr_blocks = ["0.0.0.0/0"]
}
ingress {
  from_port   = 443
  to_port     = 443
  protocol    = "tcp"
  cidr_blocks = ["0.0.0.0/0"]
}
}