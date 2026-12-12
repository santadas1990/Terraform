module "new_server" {
  source = "./modules/website"
  ami_code      = "ami-01efcd02dec460269"
  zone          = "us-west-2a"
  instance_type = "t2.small"
  key           = file("/root/Terraform_project/santanu_server.pub")

 
}