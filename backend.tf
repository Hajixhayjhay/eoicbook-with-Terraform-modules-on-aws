terraform {
  required_version = ">= 1.4.0"

  backend "s3" {
    bucket         = "epicbook-s3-bucket-aj"   # S3 bucket name
    key            = "epicbook/terraform.tfstate" # path to state file in S3
    region         = "us-east-1"
    dynamodb_table = "terraform-locks"         # DynamoDB table for locking
    encrypt        = true
  }
}
