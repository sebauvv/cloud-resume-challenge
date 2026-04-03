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

output "name_servers" {
  description = "Name servers for namecheap configuration"
  value       = aws_route53_zone.main.name_servers
}

output "acm_apex_cname_name" {
  description = "ACM DNS validation CNAME name for apex domain"
  value = try(
    [
      for dvo in aws_acm_certificate.cert.domain_validation_options :
      dvo.resource_record_name
      if dvo.domain_name == var.domain_name
    ][0],
    null
  )
}

output "acm_apex_cname_value" {
  description = "ACM DNS validation CNAME value for apex domain"
  value = try(
    [
      for dvo in aws_acm_certificate.cert.domain_validation_options :
      dvo.resource_record_value
      if dvo.domain_name == var.domain_name
    ][0],
    null
  )
}

output "AWS_ACCESS_KEY_ID" {
  value = aws_iam_access_key.github_actions_deploy.id
}

output "AWS_SECRET_ACCESS_KEY" {
  value     = aws_iam_access_key.github_actions_deploy.secret
  sensitive = true
}

output "CLOUDFRONT_DISTRIBUTION_ID" {
  value = aws_cloudfront_distribution.this.id
}