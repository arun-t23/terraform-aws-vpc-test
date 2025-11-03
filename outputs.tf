output "vpc-id" {
  value = module.vpc.vpc_id
}

## we are displaying the output of the availability zones from main.tf
# output "aws_availability_zones" {
#     value = data.aws_availability_zones.available.names
# }


output "public_subnet_ids" {
  value = module.vpc.public_subnet_ids
}
