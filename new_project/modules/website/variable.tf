variable "bucket_name" {
  description = "Unique name for the S3 bucket"
  type        = string
}

variable "environment" {
  description = "Environment tag (e.g., dev, prod)"
  type        = string
}

variable "instance_type" {
  description = "The EC2 instance type to launch"
  type        = string
  default     = "t3.micro"
}