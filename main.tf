module "vpc" {
  source       = "../terraform-aws-vpc-module"

  ### VPC VARIABLES passing to module
  cidr_block   = var.cidr
  project_name = var.project_name
  environment  = var.environment
  vpc_tags     = var.tags

  ## SUBNET variables passing to module
  public_subnet_cidrs    = var.public_subnet_cidrs


  ### Private SUBNET passing to module
  private_subnet_cidrs = var.private_subnet_cidrs 

  ### DATABASE SUBNET passing to module
  database_subnet_cidrs = var.database_subnet_cidrs

  is_vpc_peering_required = false
}

### we are just checking the availability zones available in the region by outputs.tf
# data "aws_availability_zones" "available" {
#   state = "available" 
# }