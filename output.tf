output "created_iam_users" {
  description = "The names of the IAM users created"
  value = aws_iam_user.developers[*].name
  
}
output "created_s3_buckets" {
  description = "S3 buckets created"
value = [aws_s3_bucket.env_buckets]
}
