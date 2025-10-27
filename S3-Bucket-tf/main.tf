
resource "aws_s3_bucket" "web_s3_bucket" {
    bucket = var.bucket_name
    tags = {
        Name: var.bucket_name
        Environment = var.environment
    }
}


resource "aws_s3_bucket_versioning"  "versioning" {
    bucket = aws_s3_bucket.web_s3_bucket.id
    versioning_configuration {
        status = "Enabled"
    }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "adding_encryption" {
    bucket = aws_s3_bucket.web_s3_bucket.id 
    rule {
        apply_server_side_encryption_by_default {
            sse_algorithm = "AES256"
        }
    }
}

resource "aws_s3_bucket_public_access_block"  "public_access" {
    bucket = aws_s3_bucket.web_s3_bucket.id
    block_public_acls = false
    ignore_public_acls = false
    block_public_policy = false
    restrict_public_buckets = false

}

resource "aws_s3_bucket_policy" "public_read_policy" {
  bucket = aws_s3_bucket.web_s3_bucket.id
  policy = jsonencode({
    Version: "2012-10-17",
    Statement: [
        {
            Sid: "Statement1",
            Effect: "Allow",
            Principal: "*",
            Action: "s3:GetObject",
            Resource: "${aws_s3_bucket.web_s3_bucket.arn}/*"
        }
    ]
  })
}

resource "aws_s3_object" "index_html" {
    bucket = aws_s3_bucket.web_s3_bucket.id
    key = "index.html"
    source = "index.html"
    content_type = "text/html"
}

resource "aws_s3_bucket_website_configuration" "web_config" {
    bucket = aws_s3_bucket.web_s3_bucket.id
    index_document {
        suffix = "index.html"
    }
    error_document {
        key = "index.html"
    }
}