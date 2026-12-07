terraform {
  backend "s3" {
    bucket          = "santanuterraformtffile"
    key             = "terraform.tfstate"
    region          = "us-west-2"
    dynamodb_table = "teraform-state-lock"
    use_lockfile = true
  }
}