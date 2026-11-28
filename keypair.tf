resource "aws_key_pair" "san" {
  key_name   = "santanu-key"
  public_key = file("/root/Terraform_project/santanu_server.pub")
}

