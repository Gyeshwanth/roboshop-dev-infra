variable "project" {
  default = "roboshop"
}
variable "environment" {
  default = "dev"
}

variable "zone_id" {
  default = "Z09395493F0EO6UGSZYVB"
}

variable "zone_name" {
  default = "yefy.shop"
}
variable "mysql_root_password" {
  description = "MySQL root password"
  type        = string
  sensitive   = true
}