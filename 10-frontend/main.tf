module "frontend" {
  source        = "git::https://github.com/Gyeshwanth/roboshop-infra-service.git?ref=master"
  component     = "frontend"
  rule_priority = "10"
}