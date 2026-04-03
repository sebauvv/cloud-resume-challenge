# Cloud Resume Challenge

CRC completed after leaving it undone around Aug 2025.

Live: https://sebauvv.cloud

## Implemented architecture

- **Frontend**
  - Amazon S3 bucket as origin (private)
  - Amazon CloudFront distribution in front of S3
  - CloudFront Function to redirect `www` to apex domain
- **DNS and TLS**
	- CheapName domain 
  - Amazon Route 53 hosted zone and records (`A` / `AAAA`)
  - AWS Certificate Manager certificate (DNS validation, us-east-1)
- **Backend**
  - Amazon API Gateway HTTP API
  - AWS Lambda (Python 3.13)
  - Amazon DynamoDB table (`visits`) for the counter
- **CI/CD support**
  - IAM user and access key for GitHub Actions deployment
  - Permissions for S3 object management and CloudFront invalidation

TODO: infrastructure diagram ig

## API behavior
The Lambda function increments a count attribute in DynamoDB (id = "counter") and returns JSON.

Example response:

````bash
{"count": 42}
````
