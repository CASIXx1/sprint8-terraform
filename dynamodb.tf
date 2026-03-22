resource "aws_dynamodb_table" "memos" {
  name         = "memos"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "id"

  attribute {
    name = "id"
    type = "S"
  }
}
