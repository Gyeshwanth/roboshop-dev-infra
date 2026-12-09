module "frontend_alb" {
  source                     = "terraform-aws-modules/alb/aws"
  internal                   = false
  name                       = "${var.project}-${var.env}-frontend-alb"
  vpc_id                     = local.vpc_id
  subnets                    = local.public_subnet_id
  create_security_group      = false
  security_groups            = [local.frontend_alb_sg]
  enable_deletion_protection = false # to destroy alb becz opensource alb configure this we disble
  tags = merge(
    local.common_tags,
    {
      Name = "${var.project}-${var.env}-frontend-alb"
  })
}


resource "aws_lb_listener" "frontend_alb" {
  load_balancer_arn = module.frontend_alb.arn
  port              = "443"
  protocol          = "HTTPS"
  ssl_policy        = "ELBSecurityPolicy-2016-08"
  certificate_arn   = local.acm_certificate_arn
  default_action {
    type = "fixed-response"

    fixed_response {
      content_type = "text/html"
      message_body = "<h1>Hello, I am from frontend ALB using HTTPS</h1>"
      status_code  = "200"
    }
  }
}


resource "aws_route53_record" "frontend_alb" {
  zone_id = var.zone_id
  name    = "dev.${var.zone_name}"
  type    = "A"

  alias {
    name                   = module.frontend_alb.dns_name
    zone_id                = module.frontend_alb.zone_id
    evaluate_target_health = true
  }
  allow_overwrite = true
}
