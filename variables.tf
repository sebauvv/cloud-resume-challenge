variable "frontend_path" {
  description = "Path to the frontend build directory"
  type        = string
}

variable "s3_bucket_name" {
  description = "Name of the S3 bucket to be created"
  type        = string
}

variable "domain_name" {
  type = string
}