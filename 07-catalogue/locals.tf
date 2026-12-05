locals {
  ami_id=data.aws_ami.redhat.id
  catalogue_sg_id=data.aws_ssm_parameter.catalogue_sg_id.value
  private_subnets_id=split(",",data.aws_ssm_parameter.private_subnets_ids.value)[0]
  private_subnets_ids=split(",",data.aws_ssm_parameter.private_subnets_ids.value)
  vpc_id=data.aws_ssm_parameter.vpc_id.value
  name="${var.project}-${var.environment}-catalogue"
  backend_alb_listener_arn=data.aws_ssm_parameter.backend_alb_listener_arn.value
  common_tags= {
    Project =var.project
    Environment =var.environment
    Terraform="true"

  }
}