# The event: a file arrives in incoming/ -> S3 starts the function.
data "aws_iam_role" "lab" {
  name = "LabRole"
}

data "archive_file" "check_photo" {
  type        = "zip"
  source_file = "${path.module}/../lambda/check-photo/lambda_function.py"
  output_path = "${path.module}/check-photo.zip"
}

resource "aws_lambda_function" "check_photo" {
  function_name    = "${var.prefix}-check-photo"
  role             = data.aws_iam_role.lab.arn
  runtime          = "python3.12"
  handler          = "lambda_function.lambda_handler"
  filename         = data.archive_file.check_photo.output_path
  source_code_hash = data.archive_file.check_photo.output_base64sha256
  timeout          = 10
}

resource "aws_lambda_permission" "from_uploads" {
  statement_id   = "AllowUploadsBucket"
  action         = "lambda:InvokeFunction"
  function_name  = aws_lambda_function.check_photo.function_name
  principal      = "s3.amazonaws.com"
  source_arn     = aws_s3_bucket.uploads.arn
  source_account = data.aws_caller_identity.me.account_id
}

resource "aws_s3_bucket_notification" "uploads" {
  bucket = aws_s3_bucket.uploads.id
  lambda_function {
    lambda_function_arn = aws_lambda_function.check_photo.arn
    events              = ["s3:ObjectCreated:Put"]
    filter_prefix       = "incoming/"
  }
  depends_on = [aws_lambda_permission.from_uploads]
}
