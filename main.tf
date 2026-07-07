resource "aws_iam_user" "developers" {
 count = length(var.iam_users)
 name = var.iam_users[count.index] 
}
resource "aws_s3_bucket" "env_buckets" {
  for_each = var.bucket_environments
  bucket = "suva4646-app-${each.key}"
  tags = {
    environment = each.value
  }
}
resource "aws_s3_bucket_versioning" "Prod_versioning" {
  versioning_configuration {
    status = "Enabled"
  }
  depends_on = [aws_s3_bucket.env_buckets]
bucket = "suva4646-app-dev"
}
resource "aws_s3_bucket" "secure_archive" {
  bucket = "suva4646-secure-forensics-archive"
  lifecycle {
    prevent_destroy = false
  }
}