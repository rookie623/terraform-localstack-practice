output "bucket_arn" {
  value = module.s3_upload_flow.bucket_arn
}

output "queue_arn" {
  value = module.s3_upload_flow.queue_arn
}

output "table_arn" {
  value = module.dynamodb_table.table_arn
}

output "lambda_role_arn" {
  value = module.iam_lambda_role.role_arn
}