variable "bucket_name" {
    description = "Bucket Name"
    type = string

}

variable "aws_region" {
    type = string
    default = "us-east-1"
}

variable "environment"  {
    type = string
    default = "dev"
}