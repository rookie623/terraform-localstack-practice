output "bucket_arn" {
  value = aws_s3_bucket.this.arn
}

output "queue_url" {
  value = aws_sqs_queue.this.id
}

output "queue_arn" {
  value = aws_sqs_queue.this.arn
}