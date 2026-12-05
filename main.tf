/* Not a starndard practice to assign variable
variable "instance_type" {
  type        = string
  description = "EC2 instance type for the web server"
  default     = "t2.micro"
}
*/

resource "aws_instance" "first_server" {
  for_each = var.instance_type

  ami                    = "ami-01efcd02dec460269"
  availability_zone      = "us-west-2a"
  instance_type          = each.value
  key_name               = "santanu-key"
  vpc_security_group_ids = ["sg-0b6d4adb659d5045b"]

  tags = {
    Name = "each.key"
  }

 /* connection {
    type        = "ssh"
    user        = "ubuntu"
    private_key = file("/root/Terraform_project/santanu_server")
    host        = self.public_ip
    timeout     = "5m"
  }

   provisioner "local-exec" {
      command = "echo ${self.public_ip} > server_ip.txt"
  }

   provisioner "remote-exec" {
    inline = [
      "echo ${self.public_ip} > /tmp/server_ip.txt"
    ]
  }

  provisioner "remote-exec" {
    inline = [
      "sudo apt update -y",
      "sudo apt upgrade -y",
      "sudo apt install nginx -y",
      "sudo systemctl enable nginx",
      "sudo systemctl start nginx",
      "sudo systemctl status nginx --no-pager"
    ]
  }
  */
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
