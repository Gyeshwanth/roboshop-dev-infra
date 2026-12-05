locals {
  ami_id=data.aws_ami.linux.id
  public_subnet_ids=split(",",data.aws_ssm_parameter.public_subnet_ids.value)[0]
  vpn_sg_id=data.aws_ssm_parameter.vpc_sg_id.value
  common_tags={
    project=var.project
    Terraform ="true"
    Environment = var.environment
  }
}