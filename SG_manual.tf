resource "aws_security_group" "manual_SG" {
  name = "manual_SG"

  tags = {
    Name = "manual_SG"
  }
}
