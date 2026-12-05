variable "my_cidr_block" {
  default = "10.0.0.0/16"
}
variable "env" {
  default = "dev"
}
variable "project" {
  default = "roboshop"
}
variable "pub_subnet_cidr" {
  default = ["10.0.1.0/24","10.0.2.0/24"]
}
variable "priv_subnet_cidr" {
  default = ["10.0.11.0/24","10.0.12.0/24"]
}
variable "database_subnet_cidr" {
  default = ["10.0.21.0/24","10.0.22.0/24"]
}