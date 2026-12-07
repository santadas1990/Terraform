terraform {
  backend "s3" {
<<<<<<< HEAD
    bucket = "santanuterraformtffile"
    key    = "terraform.tfstate"
    region = "us-west-2"
=======
    bucket          = "santanuterraformtffile"
    key             = "terraform.tfstate"
    region          = "us-west-2"
    dynamodb_table = "teraform-state-lock"
>>>>>>> 3a3eb830ec83ae5a01ae69f7de1d0b59dbe6d3d3
  }
}