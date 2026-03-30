resource "aws_lambda_permission" "apigw_lambda_permission" {
  statement_id  = "AllowVisitsAPIInvoke"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.lambda_func.function_name
  principal     = "apigateway.amazonaws.com"

  source_arn = "${aws_apigatewayv2_api.api_visit_counter.execution_arn}/*"
}

data "aws_iam_policy_document" "assume_role" {
  statement {
    effect = "Allow"

    principals {
      type        = "Service"
      identifiers = ["lambda.amazonaws.com"]
    }

    actions = ["sts:AssumeRole"]
  }
}

resource "aws_iam_role" "lambda_permission" {
  name               = "lambda_crc_test_role"
  assume_role_policy = data.aws_iam_policy_document.assume_role.json
}

data "aws_iam_policy_document" "lambda_dynamodb_post" {
  statement {
    effect = "Allow"

    actions = [
      "dynamodb:PutItem",
      "dynamodb:UpdateItem"
    ]

    resources = [
      aws_dynamodb_table.visits-table.arn
    ]
  }
}

resource "aws_iam_policy" "dynamodb_post_access" {
  name        = "UpdateAddVisitsPolicy"
  path        = "/"
  description = "IAM policy for dynamodb access from lambda function"

  policy = data.aws_iam_policy_document.lambda_dynamodb_post.json
}

data "archive_file" "py_data" {
  type        = "zip"
  source_file = "${path.module}/lambda/lambda.py"
  output_path = "${path.module}/lambda/function.zip"
}

resource "aws_lambda_function" "lambda_func" {
  filename         = data.archive_file.py_data.output_path
  function_name    = "test_tf_lambda"
  role             = aws_iam_role.lambda_permission.arn
  handler          = "lambda.lambda_handler"
  source_code_hash = data.archive_file.py_data.output_base64sha256

  runtime = "python3.13"

  environment {
    variables = {
      TABLE_NAME = "visits"
    }
  }
}

resource "aws_iam_role_policy_attachment" "lambda-dynamodb-add-visits-attach" {
  role       = aws_iam_role.lambda_permission.name
  policy_arn = aws_iam_policy.dynamodb_post_access.arn
}
