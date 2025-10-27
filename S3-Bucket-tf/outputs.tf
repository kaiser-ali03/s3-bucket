output "bucket_name" {
    description = "name of bucket"
    value = aws_s3_bucket.web_s3_bucket.bucket
}

output "bucket_arn" {
    description = " bucket arn"
    value = aws_s3_bucket.web_s3_bucket.arn
}

output "website_url" {
    description =  "Static website endpoint "
    value = aws_s3_bucket.web_s3_bucket.website_endpoint

}