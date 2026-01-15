locals {
  env = var.environment  
  vpc_name = "${local.env}-${var.vpc_name}"
  public_subnet1_name = "${local.env}-${var.public_subnet1}"
  public_subnet2_name = "${local.env}-${var.public_subnet2}"
  public_subnet3_name = "${local.env}-${var.public_subnet3}"

  private_subnet1_name = "${local.env}-${var.private_subnet1}"
  private_subnet2_name = "${local.env}-${var.private_subnet2}"
  private_subnet3_name = "${local.env}-${var.private_subnet3}"
}