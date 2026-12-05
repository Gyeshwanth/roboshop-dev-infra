data "aws_ami" "redhat" {
  most_recent = true
  owners = ["973714476881"]

  filter {
    name = "name"
    values = ["Redhat-9-DevOps-Practice"]
  }
  filter {
    name = "platform-details"
    values = ["Red Hat Enterprise Linux"]
  }
  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

data "aws_ssm_parameter" "bastion_sg_id" {
  name = "/${var.project}/${var.environment}/bastion_sg_id"
}

data "aws_ssm_parameter" "public_subnets_ids" {
  name = "/${var.project}/${var.environment}/public_subnet_ids"
}
