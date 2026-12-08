# ec2 required sg
resource "aws_ssm_parameter" "sg_id" {
  name  = "/${var.project}/${var.env}/bastion_sg_id"
  type  = "String"
  value = module.bastion.sg_id
}

# ec2 required sg
resource "aws_ssm_parameter" "frontend_sg_id" {
  name  = "/${var.project}/${var.env}/frontend_sg_id"
  type  = "String"
  value = module.frontend.sg_id
}
resource "aws_ssm_parameter" "frontend_alb_sg_id" {
  name  = "/${var.project}/${var.env}/frontend_alb_sg_id"
  type  = "String"
  value = module.frontend_alb.sg_id
}

resource "aws_ssm_parameter" "backend_alb_sg_id" {
  name = "/${var.project}/${var.env}/backend_alb_sg_id"
  type = "String"
  value = module.backend_alb.sg_id
}
resource "aws_ssm_parameter" "vpn_sg_id" {
  name = "/${var.project}/${var.env}/vpn_sg_id"
  type = "String"
  value = module.open_vpn.sg_id
}

resource "aws_ssm_parameter" "mongodb_sg_id" {
  name = "/${var.project}/${var.env}/mongodb_sg_id"
  type = "String"
  value = module.mongodb.sg_id
}

resource "aws_ssm_parameter" "redis_sg_id" {
  name = "/${var.project}/${var.env}/redis_sg_id"
  type = "String"
  value = module.redis.sg_id
}

resource "aws_ssm_parameter" "mysql_sg_id" {
  name = "/${var.project}/${var.env}/mysql_sg_id"
  type = "String"
  value = module.mysql.sg_id
}

resource "aws_ssm_parameter" "rabbitmq_sg_id" {
  name = "/${var.project}/${var.env}/rabbitmq_sg_id"
  type = "String"
  value = module.rabbitmq.sg_id
}

resource "aws_ssm_parameter" "catalogue_sg_id" {
  name = "/${var.project}/${var.env}/catalogue_sg_id"
  type = "String"
  value = module.catalogue.sg_id
}

resource "aws_ssm_parameter" "cart_sg_id" {
  name = "/${var.project}/${var.env}/cart_sg_id"
  type = "String"
  value = module.cart.sg_id
}
resource "aws_ssm_parameter" "user_sg_id" {
  name = "/${var.project}/${var.env}/user_sg_id"
  type = "String"
  value = module.user.sg_id
}
resource "aws_ssm_parameter" "shipping_sg_id" {
  name = "/${var.project}/${var.env}/shipping_sg_id"
  type = "String"
  value = module.shipping.sg_id
}

resource "aws_ssm_parameter" "payment_sg_id" {
  name = "/${var.project}/${var.env}/payment_sg_id"
  type = "String"
  value = module.payment.sg_id
}