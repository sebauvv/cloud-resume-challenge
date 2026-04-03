output "dynamodb_arn" {
  description = "ARN value for IAM lambda policy"
  value       = aws_dynamodb_table.visits-table.arn
}

output "api_endpoint" {
  description = "API gateway default endpoint"
  value       = aws_apigatewayv2_api.api_visit_counter.api_endpoint
}

output "cloudfront_domain_name" {
	description = "CloudFront distribution domain name"
	value       = aws_cloudfront_distribution.this.domain_name
}