
module "new_server" {
  source = "./modules/websites"

  ami               = "ami-01efcd02dec460269"
  availability_zone = "us-west-2a"
  instance_type     = "t2.small"
  public_key        = file("${path.root}/santanu_server.pub")

}
