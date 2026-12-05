module "frontend" {
  source         = "git::https://github.com/Gyeshwanth/terraform-aws-securitygroup.git?ref=main"
  environment    = var.env
  project        = var.project
  sg_description = var.frontend_description
  sg_name        = var.frontend_name
  vpc_id         = local.vpc_id
}


module "bastion" {
  source         = "git::https://github.com/Gyeshwanth/terraform-aws-securitygroup.git?ref=main"
  environment    = var.env
  project        = var.project
  sg_description = var.bastion_description
  sg_name        = var.bastion_name
  vpc_id         = local.vpc_id
}

module "backend_alb" {
  source         = "git::https://github.com/Gyeshwanth/terraform-aws-securitygroup.git?ref=main"
  environment    = var.env
  project        = var.project
  sg_description = var.backend_alb_description
  sg_name        = var.backend_alb_name
  vpc_id         = local.vpc_id
}

module "open_vpn" {
  source         = "git::https://github.com/Gyeshwanth/terraform-aws-securitygroup.git?ref=main"
  environment    = var.env
  project        = var.project
  sg_description = var.open_vpn_description
  sg_name        = var.open_vpn_name
  vpc_id         = local.vpc_id
}

module "mongodb" {
  source         = "git::https://github.com/Gyeshwanth/terraform-aws-securitygroup.git?ref=main"
  environment    = var.env
  project        = var.project
  sg_description = var.mongodb_description
  sg_name        = var.mongodb_name
  vpc_id         = local.vpc_id
}


module "redis" {
  source = "git::https://github.com/Gyeshwanth/terraform-aws-securitygroup.git?ref=main"

  environment    = var.env
  project        = var.project
  sg_description = var.redis_description
  sg_name        = var.redis_name
  vpc_id         = local.vpc_id
}

module "mysql" {
  source = "git::https://github.com/Gyeshwanth/terraform-aws-securitygroup.git?ref=main"

  environment    = var.env
  project        = var.project
  sg_description = var.mysql_description
  sg_name        = var.mysql_name
  vpc_id         = local.vpc_id
}

module "rabbitmq" {
  source = "git::https://github.com/Gyeshwanth/terraform-aws-securitygroup.git?ref=main"

  environment    = var.env
  project        = var.project
  sg_description = var.rabbitmq_description
  sg_name        = var.rabbitmq_name
  vpc_id         = local.vpc_id
}



module "catalogue" {
  source = "git::https://github.com/Gyeshwanth/terraform-aws-securitygroup.git?ref=main"

  environment    = var.env
  project        = var.project
  sg_description = var.catalogue_description
  sg_name        = var.catalogue_name
  vpc_id         = local.vpc_id
}



# allow ssh 22 and application port 8080 from vpn to catalogue
# allow ssh 22 and application port 8080 from  to catalogue
# allow  application port 8080 from  backend_alb to catalogue  reason alb target group is catalogue
# allow mongo db port to mongodb from catalogue to mongodb

resource "aws_security_group_rule" "catalogue_vpn" {
  count = length(var.catalogue_ports)
  type              = "ingress"
  from_port         = var.catalogue_ports[count.index]
  to_port           = var.catalogue_ports[count.index]
  protocol          = "tcp"
  source_security_group_id = module.open_vpn.sg_id  # even use inserted  source_security_group_id mention public ipaddress od vpn
  security_group_id = module.catalogue.sg_id
  description = "Allow inbound SSH and application access from VPN to Catalogue"


}

resource "aws_security_group_rule" "catalogue_bastion" {
  count = length(var.catalogue_ports)
  type              = "ingress"
  from_port         = var.catalogue_ports[count.index]
  to_port           = var.catalogue_ports[count.index]
  protocol          = "tcp"
  source_security_group_id = module.bastion.sg_id
  security_group_id = module.catalogue.sg_id
  description = "Allow inbound SSH and application access from Bastion to Catalogue"

}

resource "aws_security_group_rule" "catalogue_backend_alb" {

  type              = "ingress"
  from_port         = 8080
  to_port           = 8080
  protocol          = "tcp"
  source_security_group_id = module.backend_alb.sg_id
  security_group_id = module.catalogue.sg_id
  description = "Allow inbound application traffic from Backend ALB target group to Catalogue on TCP port 8080"
}

resource "aws_security_group_rule" "mongodb_catalogue" {
  type              = "ingress"
  from_port         = 27017
  to_port           = 27017
  protocol          = "tcp"
  source_security_group_id = module.catalogue.sg_id
  security_group_id = module.mongodb.sg_id
  description = "Allow inbound MongoDB connections from Catalogue backend on TCP port 27017"

}




# allow bastion sg to access redis (rule 22, 6379 )
resource "aws_security_group_rule" "redis_bastion" {
  count                    = length(var.redis_ports)
  type                     = "ingress"
  from_port                = var.redis_ports[count.index]
  to_port                  = var.redis_ports[count.index]
  protocol                 = "tcp"
  source_security_group_id = module.bastion.sg_id
  security_group_id        = module.redis.sg_id
  description = "Allow inbound SSH and Redis access from Bastion to Redis"

}

# allow vpn sg to access redis (rule 22, 6379 ) r else cdir block mention ipaddress of vpn
resource "aws_security_group_rule" "redis_vpn" {
  count                    = length(var.redis_ports)
  type                     = "ingress"
  from_port                = var.redis_ports[count.index]
  to_port                  = var.redis_ports[count.index]
  protocol                 = "tcp"
  source_security_group_id = module.open_vpn.sg_id
  security_group_id        = module.redis.sg_id
  description = "Allow inbound SSH and Redis access from VPN to Redis"

}


# allow bastion sg to access mysql (rule 22, 3306 )
resource "aws_security_group_rule" "mysql_bastion" {
  count                    = length(var.mysql_ports)
  type                     = "ingress"
  from_port                = var.mysql_ports[count.index]
  to_port                  = var.redis_ports[count.index]
  protocol                 = "tcp"
  source_security_group_id = module.bastion.sg_id
  security_group_id        = module.mysql.sg_id
  description = "Allow inbound SSH and MySQL access from Bastion to MySQL"

}

# allow vpn sg to access mysql (rule 22, 3306 ) r else cdir block mention ipaddress of vpn
resource "aws_security_group_rule" "mysql_vpn" {
  count                    = length(var.mysql_ports)
  type                     = "ingress"
  from_port                = var.mysql_ports[count.index]
  to_port                  = var.mysql_ports[count.index]
  protocol                 = "tcp"
  source_security_group_id = module.open_vpn.sg_id
  security_group_id        = module.mysql.sg_id
  description = "Allow inbound SSH and MySQL access from VPN to MySQL"

}



# allow bastion sg to access rabbitmq (rule 22, 5672 )
resource "aws_security_group_rule" "rabbitmq_bastion" {
  count                    = length(var.rabbitmq_ports)
  type                     = "ingress"
  from_port                = var.rabbitmq_ports[count.index]
  to_port                  = var.rabbitmq_ports[count.index]
  protocol                 = "tcp"
  source_security_group_id = module.bastion.sg_id
  security_group_id        = module.rabbitmq.sg_id
  description = "Allow inbound SSH and RabbitMQ access from Bastion to RabbitMQ"

}

# allow vpn sg to access rabbitmq (rule 22, 5672 ) r else cdir block mention ipaddress of vpn
resource "aws_security_group_rule" "rabbitmq_vpn" {
  count                    = length(var.rabbitmq_ports)
  type                     = "ingress"
  from_port                = var.rabbitmq_ports[count.index]
  to_port                  = var.rabbitmq_ports[count.index]
  protocol                 = "tcp"
  source_security_group_id = module.open_vpn.sg_id
  security_group_id        = module.rabbitmq.sg_id
  description = "Allow inbound SSH and RabbitMQ access from VPN to RabbitMQ"

}

# allow bastion sg to access monogdb (rule 22, 27017 )
resource "aws_security_group_rule" "mongodb_bastion" {
  count                    = length(var.mongodb_ports)
  type                     = "ingress"
  from_port                = var.mongodb_ports[count.index]
  to_port                  = var.mongodb_ports[count.index]
  protocol                 = "tcp"
  source_security_group_id = module.bastion.sg_id
  security_group_id        = module.mongodb.sg_id
  description = "Allow inbound SSH and MongoDB access from Bastion to MongoDB"

}
# allow vpn sg to access monogdb (rule 22, 27017 ) r else cdir block mention ipaddress of vpn
resource "aws_security_group_rule" "mongodb_vpn" {
  count                    = length(var.mongodb_ports)
  type                     = "ingress"
  from_port                = var.mongodb_ports[count.index]
  to_port                  = var.mongodb_ports[count.index]
  protocol                 = "tcp"
  source_security_group_id = module.open_vpn.sg_id
  security_group_id        = module.mongodb.sg_id
  description = "Allow inbound SSH and MongoDB access from VPN to MongoDB"
}


# 22,443,1194,943
resource "aws_security_group_rule" "open_vpn" {
  count             = length(var.vpn_ports)
  type              = "ingress"
  from_port         = var.vpn_ports[count.index]
  to_port           = var.vpn_ports[count.index]
  protocol          = "tcp"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = module.open_vpn.sg_id
  description = "Allow inbound VPN client(laptop) connections on configured TCP ports"

}

# to connect from open_vpn to backend_alb
resource "aws_security_group_rule" "backend_alb_vpn" {
  type                     = "ingress"
  from_port                = 80
  to_port                  = 80
  protocol                 = "tcp"
  source_security_group_id = module.open_vpn.sg_id
  security_group_id        = module.backend_alb.sg_id
  description = "Allow inbound HTTP access from OpenVPN to Backend ALB on TCP port 80"
}



# to connect from bastion to backend_alb
resource "aws_security_group_rule" "backend_alb_bastion" {
  type                     = "ingress"
  from_port                = 80
  to_port                  = 80
  protocol                 = "tcp"
  source_security_group_id = module.bastion.sg_id
  security_group_id        = module.backend_alb.sg_id
  description = "Allow inbound HTTP access from Bastion to Backend ALB on TCP port 80"

}

# connection from laptop to bastion
resource "aws_security_group_rule" "bastion" {
  type              = "ingress"
  from_port         = 22
  to_port           = 22
  protocol          = "tcp"
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = module.bastion.sg_id
  description = "Allow inbound SSH access from  laptop to Bastion on TCP port 22"
}

