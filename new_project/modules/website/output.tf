output "bucket_arn" {
  description = "The ARN of the created S3 bucket"
  value       = aws_s3_bucket.this.arn
}

output "instance_new" {
  description = "The ARN of the created S3 bucket"
  value       = aws_instance.web_server.ami.id
}