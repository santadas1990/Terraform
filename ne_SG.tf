resource "aws_security_group" "manual_SG_3" {
  name   = "manual_SG_3-${terraform.workspace}"
  vpc_id = var.vpc_id
}