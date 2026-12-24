# What must outlive a server: items in DynamoDB, files in S3.
resource "aws_dynamodb_table" "items" {
  name         = "${var.prefix}-items"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "id"
  attribute {
    name = "id"
    type = "S"
  }
}

resource "aws_s3_bucket" "uploads" {
  bucket        = "${var.prefix}-uploads-${data.aws_caller_identity.me.account_id}"
  force_destroy = true # terraform destroy also deletes the files in it. Fine for a demo, never for real data.
}
