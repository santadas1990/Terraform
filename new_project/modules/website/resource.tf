resource "aws_key_pair" "san2" {
  key_name   = "santanu-key2"
  public_key = var.key
}

resource "aws_instance" "first_server" {
  ami                    = var.ami_code
  availability_zone      = var.zone
  instance_type          = var.instance_type
  vpc_security_group_ids = ["sg-0b6d4adb659d5045b"]
  key_name               = aws_key_pair.san2.key_name
  tags = {
    Name = "New-instance"
  }

}

