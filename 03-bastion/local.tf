
locals {
  ami_id=data.aws_ami.redhat.id
  bastion_sg_id=data.aws_ssm_parameter.bastion_sg_id.value
  public_subnets_ids= split(",",data.aws_ssm_parameter.public_subnets_ids.value)[0]
  common_tags = {
    Project = var.project
    Environment = var.environment
    Terraform = "true"
  }
}