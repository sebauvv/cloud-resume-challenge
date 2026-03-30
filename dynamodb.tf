resource "aws_dynamodb_table" "visits-table" {
  name         = "visits"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "id"

  attribute {
    name = "id"
    type = "S"
  }

  tags = {
    Name        = "crc-db"
    Environment = "development"
  }
}
