#Configure the AWS Provider
provider "aws" {
  region = "us-west-2"
}

module "dev_bucket" {
  source      = "./modules/s3-bucket"
  bucket_name = "my-unique-app-dev-bucket-2026"
  environment = "dev"
}

module "prod_bucket" {
  source      = "./modules/s3-bucket"
  bucket_name = "my-unique-app-prod-bucket-2026"
  environment = "prod"
}