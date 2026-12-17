# output "bucket_arn" {
#   description = "The ARN of the S3 bucket"
#   value       = aws_s3_bucket.tf-learning-bucket.arn
# }

# output "bucket_region_domain_name" {
#   description = "The regional domain name of the S3 bucket"
#   value       = aws_s3_bucket.tf-learning-bucket.bucket_regional_domain_name
# }


# data "aws_availability_zones" "available" {
#   state = "available"
# }
# output "availability_zones" {
#   description = "The list of availability zones in the region"
#   value       = data.aws_availability_zones.available.names
# }

# output "vpc_id" {
#   description = "The ID of the VPC"
#   value       = aws_vpc.tf-learning-vpc.id
# }
# output "vpc_arn" {
#   description = "The ARN of the VPC"
#   value       = aws_vpc.tf-learning-vpc.arn
# }
# output "vpc_cidr_block" {
#   description = "The CIDR block of the VPC"
#   value       = aws_vpc.tf-learning-vpc.cidr_block
# }

# output "subnet_ids" {
#   description = "The IDs of the subnets"
#   value       = [aws_subnet.private_subnet_1.id, aws_subnet.public_subnet_1.id]
# }

# output "internet_gateway_id" {
#   description = "The ID of the internet gateway"
#   value       = aws_internet_gateway.tf-learning-internet-gateway.id
# }


# current region
data "aws_region" "current" {}
#availability zones
data "aws_availability_zones" "available" {
  state = "available"
}

output "availability_zones" {
  description = "The list of availability zones in the region"
  value       = data.aws_availability_zones.available.names
}

#output "region" {
output "region" {
 description = "The current AWS region" 
  value       = data.aws_region.current.region
  }

#data account id
data "aws_caller_identity" "current" {}
output "account_id" {
  description = "The AWS account ID"
  value       = data.aws_caller_identity.current.account_id
  
}