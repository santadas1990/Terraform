terraform {
  backend "s3" {
    bucket          = "santanuterraformtffile"
    key             = "terraform.tfstate"
    region          = "us-west-2"
  }
}