resource "aws_apigatewayv2_api" "api_visit_counter" {
  name          = "visits-api"
  protocol_type = "HTTP"

	cors_configuration {
    allow_origins = [
      "https://sebauvv.cloud"
    ]
    allow_methods = ["POST", "OPTIONS"]
    allow_headers = [
      "content-type",
      "authorization",
      "x-amz-date",
      "x-api-key",
      "x-amz-security-token"
    ]
    max_age = 300
  }
}


resource "aws_apigatewayv2_integration" "api_visit_integration" {
  api_id           = aws_apigatewayv2_api.api_visit_counter.id
  integration_type = "AWS_PROXY"

  connection_type      = "INTERNET"
  description          = "Visits API integration"
  integration_method   = "POST"
  integration_uri      = aws_lambda_function.lambda_func.invoke_arn
  passthrough_behavior = "WHEN_NO_MATCH"

}

resource "aws_apigatewayv2_route" "api_visit_route" {
  api_id    = aws_apigatewayv2_api.api_visit_counter.id
  route_key = "POST /api-visits"
  target    = "integrations/${aws_apigatewayv2_integration.api_visit_integration.id}"
}

resource "aws_apigatewayv2_deployment" "api_visit_deployment" {
  api_id      = aws_apigatewayv2_api.api_visit_counter.id
  description = "Visits API deployment"

  lifecycle {
    create_before_destroy = true
  }
}

resource "aws_apigatewayv2_stage" "api_visit_stage" {
  api_id = aws_apigatewayv2_api.api_visit_counter.id
  name   = "$default"

  # deployment_id = aws_apigatewayv2_deployment.api_visit_deployment.id
  auto_deploy = true

}
