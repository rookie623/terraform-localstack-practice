provider "aws" {
  region                      = "us-east-1"
  access_key                  = "test"
  secret_key                  = "test"
  skip_credentials_validation = true
  skip_metadata_api_check     = true
  skip_requesting_account_id  = true

  endpoints {
    s3       = "http://192.168.110.146:4566"
    dynamodb = "http://192.168.110.146:4566"
    iam      = "http://192.168.110.146:4566"
    lambda   = "http://192.168.110.146:4566"
    ec2      = "http://192.168.110.146:4566"
    sqs      = "http://192.168.110.146:4566"
  }
}

module "iam_lambda_role" {
  source     = "./modules/iam-lambda-role"
  role_name  = "lambda-s3-reader-role"
  bucket_arn = module.s3_upload_flow.bucket_arn
}

module "s3_upload_flow" {
  source      = "./modules/s3-upload-flow"
  bucket_name = var.bucket_name
  queue_name  = var.queue_name
}

module "dynamodb_table" {
  source     = "./modules/dynamodb-table"
  table_name = var.table_name
}