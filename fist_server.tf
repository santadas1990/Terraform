resource "aws_instance" "first_server" {
  ami                    = "ami-01efcd02dec460269"
  availability_zone      = "us-west-2a"
  instance_type          = "t2.nano"
  key_name               = "santanu-key"
  vpc_security_group_ids = ["sg-0b6d4adb659d5045b"]

  provisioner "local-exec" {
    command = "echo ${self.public_ip} > server_ip.txt"
  }
  tags = {
    Name = "new-instance"
  }
}

resource "aws_volume_attachment" "ebs_att" {
  device_name = "/dev/sdh"
  volume_id   = aws_ebs_volume.example.id
  instance_id = aws_instance.first_server.id
}

resource "aws_ebs_volume" "example" {
  availability_zone = "us-west-2a"
  size              = 1
}
