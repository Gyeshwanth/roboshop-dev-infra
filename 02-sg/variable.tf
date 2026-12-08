variable "env" {
  default = "dev"
}
variable "project" {
  default = "roboshop"
}
variable "frontend_description" {
  default = "created sg for frontend"
}
variable "frontend_name" {
  default = "frontend"
}

variable "bastion_description" {
  default = "created sg for bastion"
}
variable "bastion_name" {
  default = "bastion"
}

variable "backend_alb_description" {
  default = "created sg for backend_alb"
}
variable "backend_alb_name" {
  default = "backend_alb"
}
variable "frontend_alb_description" {
  default = "created sg for frontend_alb"
}
variable "frontend_alb_name" {
  default = "frontend_alb"
}
variable "open_vpn_description" {
  default = "created sg for open_vpn"
}
variable "open_vpn_name" {
  default = "open_vpn"
}

variable "mongodb_description" {
  default = "created sg for mongodb"
}
variable "mongodb_name" {
  default = "mongodb"
}

variable "redis_description" {
  default = "created sg for redis"
}
variable "redis_name" {
  default = "redis"
}
variable "rabbitmq_description" {
  default = "created sg for rabbitmq"
}
variable "rabbitmq_name" {
  default = "rabbitmq"
}
variable "mysql_description" {
  default = "created sg for mysql"
}
variable "mysql_name" {
  default = "mysql"
}

variable "catalogue_name" {
  default = "catalogue"
}
variable "catalogue_description" {
  default = "created sg for catalogue"
}


variable "user_description" {
  default = "created sg for user"
}
variable "user_name" {
  default = "user"
}


variable "cart_description" {
  default = "created sg for cart"
}
variable "cart_name" {
  default = "cart"
}

variable "shipping_description" {
  default = "created sg for shipping"
}
variable "shipping_name" {
  default = "shipping"
}

variable "payment_description" {
  default = "created sg for payment"
}
variable "payment_name" {
  default = "payment"
}


variable "vpn_ports" {
  type = list(number)
  default = [22,443,1194,943]
}
variable "mongodb_ports" {
  default = [22,27017]
}
variable "redis_ports" {
  default = [22,6379]
}
variable "mysql_ports" {
  default = [22, 3306]
}

variable "rabbitmq_ports" {
  default = [22, 5672]
}
variable "catalogue_ports" {
  default = [22,8080]
}
variable "user_ports" {
  default = [22,8080]
}
variable "cart_ports" {
  default = [22,8080]
}
variable "shipping_ports" {
  default = [22,8080]
}
variable "payment_ports" {
  default = [22,8080]
}



