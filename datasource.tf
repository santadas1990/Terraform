data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"]

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }

  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

output "ubuntu_ami_id" {
  description = "AMI ID of the latest official Ubuntu 22.04 LTS image in the configured AWS region."
  value       = data.aws_ami.ubuntu.id
}

output "ubuntu_ami_name" {
  description = "Exact name of the Ubuntu AMI selected by the data source."
  value       = data.aws_ami.ubuntu.name
}