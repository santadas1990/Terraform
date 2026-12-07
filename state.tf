terraform {
  backend "s3" {
    bucket          = "santanuterraformtffile"
    key             = "/root/Terraform_project/terraform.tfstate"
    region          = "us-west-2"
  }
}