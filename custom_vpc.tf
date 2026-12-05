//Created customvpc using localvariable
locals {
  vpc_cidr = "172.31.0.0/16"

  # Define your custom subnets here
  custom_subnets = {
    public_web = {
      cidr_block        = "172.31.80.0/20"
      availability_zone = "us-west-2a"
      public            = true
    }
    private_app = {
      cidr_block        = "172.31.96.0/20"
      availability_zone = "us-west-2b"
      public            = false
    }
    private_db = {
      cidr_block        = "172.31.112.0/20"
      availability_zone = "us-west-2b"
      public            = false
    }
  }
}

resource "aws_vpc" "main" {
  cidr_block = local.vpc_cidr
  tags = {
    Name = "custom-vpc"
  }
}

resource "aws_subnet" "custom" {
  for_each = local.custom_subnets

  vpc_id                  = aws_vpc.main.id
  cidr_block              = each.value.cidr_block
  availability_zone       = each.value.availability_zone
  map_public_ip_on_launch = each.value.public

  tags = {
    Name = each.key
    Tier = each.value.public ? "Public" : "Private"
  }
}


