module "new_server" {
  source        = "./modules/website"
  ami_code      = "${var.ami_code}"
  zone          = "${var.zone}"
  instance_type = "${var.instance_type}"
  key_name      = "${var.key_name}"
  key           = file("/root/Terraform_project/santanu_server.pub")

}