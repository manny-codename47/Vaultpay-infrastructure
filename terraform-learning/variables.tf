variable "owner" {
  description = "owner of the bucket"
  type        = string

}
variable "VPC_cidr_block" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "192.168.0.0/16"
}

variable "environment" {
  description = "AWS environment"
  type        = string
  #default     = "learning terraform"
}

variable "region" {
  description = "AWS region"
  type        = string
  #default     = "eu-west-2"
}
variable "private_subnet_cidr_block" {
  description = "CIDR block for the private subnet"
  type        = list(string)

}

# variable "instance_type" {
#   description = "EC2 instance type"
#   type        = string
#   #default     = "t3.micro"
# }
