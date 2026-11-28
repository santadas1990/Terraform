resource "aws_security_group" "new_sg" {
  name        = "new-sg"
  description = "No ingress and no egress"
  vpc_id      = "vpc-07c1718d294f43643"

  ingress = []

  egress = []

  tags = {
    Name = "new-sg"
  }
}
