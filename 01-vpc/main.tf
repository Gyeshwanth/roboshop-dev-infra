
module "vpc" {
  source = "git::https://github.com/Gyeshwanth/terraform-module.git//aws-vpc-module?ref=main"

  cidr_block         = var.my_cidr_block
  environment        = var.env
  project            = var.project
  public_subnet_cidir = var.pub_subnet_cidr
  private_subnet_cidir = var.priv_subnet_cidr
  database_subnet_cidir = var.database_subnet_cidr
 is_peering_request = true
}