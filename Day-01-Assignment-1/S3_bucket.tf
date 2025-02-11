provider "aws" {
  region     = "us-east-1"
}

variable "bucket_name" {
  default = "akshay-s3-bucket-terraform"
}

variable "env" {
  default = "Development"
}

# S3 bucket resouce
resource "aws_s3_bucket" "sampleS3bucket" {
  bucket = var.bucket_name

  tags = {
    Name        = var.bucket_name
    Environment = var.env
  }

  lifecycle {
    ignore_changes = [tags, tags_all]
  }
}

output "aws_s3_bucket_details" {
  value = aws_s3_bucket.sampleS3bucket.arn

}

# static side configuration
resource "aws_s3_bucket_website_configuration" "static_site_config" {
  bucket = aws_s3_bucket.sampleS3bucket.id

  index_document {
    suffix = "index.html"
  }

  error_document {
    key = "index.html"
  }
}

# Public get policy
resource "aws_s3_bucket_policy" "public_read_policy" {
  bucket = aws_s3_bucket.sampleS3bucket.id
  policy = jsonencode({
    Version = "2012-10-17",
    Statement = [
      {
        Effect    = "Allow",
        Principal = "*",
        Action    = "s3:GetObject",
        Resource  = "${aws_s3_bucket.sampleS3bucket.arn}/*"
      }
    ]
  })
}

# open bucket policy
resource "aws_s3_bucket_public_access_block" "public_access" {
  bucket = aws_s3_bucket.sampleS3bucket.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

output "website_url" {
  value = aws_s3_bucket_website_configuration.static_site_config.website_endpoint
}