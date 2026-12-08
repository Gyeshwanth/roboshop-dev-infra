module "component" {
  for_each = var.components
  source        = "git::https://github.com/Gyeshwanth/roboshop-infra-service.git?ref=master"
  component     = each.key
  rule_priority = each.value.rule_priority
}