
data "aws_ami" "linux" {

  owners      = ["444663524611"]
  most_recent = true

  filter {
    name   = "name"
    values = ["OpenVPN Access Server Community Image"]
  }

  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }

  filter {
    name   = "state"
    values = ["available"]
  }
}

data "aws_ssm_parameter" "public_subnet_ids" {
  name = "/${var.project}/${var.environment}/public_subnet_ids"
}

data "aws_ssm_parameter" "vpc_sg_id" {
  name = "/${var.project}/${var.environment}/vpn_sg_id"
}