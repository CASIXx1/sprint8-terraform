resource "aws_api_gateway_rest_api" "memos_api" {
  name = "memos-api"
}

resource "aws_api_gateway_resource" "memos" {
  rest_api_id = aws_api_gateway_rest_api.memos_api.id
  parent_id   = aws_api_gateway_rest_api.memos_api.root_resource_id
  path_part   = "memos"
}

resource "aws_api_gateway_resource" "memo_id" {
  rest_api_id = aws_api_gateway_rest_api.memos_api.id
  parent_id   = aws_api_gateway_resource.memos.id
  path_part   = "{id}"
}

# POST /memos
resource "aws_api_gateway_method" "post_memos" {
  rest_api_id   = aws_api_gateway_rest_api.memos_api.id
  resource_id   = aws_api_gateway_resource.memos.id
  http_method   = "POST"
  authorization = "NONE"
}

resource "aws_api_gateway_integration" "post_memos_integration" {
  rest_api_id             = aws_api_gateway_rest_api.memos_api.id
  resource_id             = aws_api_gateway_resource.memos.id
  http_method             = aws_api_gateway_method.post_memos.http_method
  integration_http_method = "POST"
  type                    = "AWS_PROXY"
  uri                     = aws_lambda_function.create_memo_lambda.invoke_arn
}

# GET /memos
resource "aws_api_gateway_method" "get_memos" {
  rest_api_id   = aws_api_gateway_rest_api.memos_api.id
  resource_id   = aws_api_gateway_resource.memos.id
  http_method   = "GET"
  authorization = "NONE"
}

resource "aws_api_gateway_integration" "get_memos_integration" {
  rest_api_id             = aws_api_gateway_rest_api.memos_api.id
  resource_id             = aws_api_gateway_resource.memos.id
  http_method             = aws_api_gateway_method.get_memos.http_method
  integration_http_method = "POST"
  type                    = "AWS_PROXY"
  uri                     = aws_lambda_function.get_memos_lambda.invoke_arn
}

# GET /memos/{id}
resource "aws_api_gateway_method" "get_memo" {
  rest_api_id   = aws_api_gateway_rest_api.memos_api.id
  resource_id   = aws_api_gateway_resource.memo_id.id
  http_method   = "GET"
  authorization = "NONE"
}

resource "aws_api_gateway_integration" "get_memo_integration" {
  rest_api_id             = aws_api_gateway_rest_api.memos_api.id
  resource_id             = aws_api_gateway_resource.memo_id.id
  http_method             = aws_api_gateway_method.get_memo.http_method
  integration_http_method = "POST"
  type                    = "AWS_PROXY"
  uri                     = aws_lambda_function.get_memo_lambda.invoke_arn
}

# PUT /memos/{id}
resource "aws_api_gateway_method" "update_memo" {
  rest_api_id   = aws_api_gateway_rest_api.memos_api.id
  resource_id   = aws_api_gateway_resource.memo_id.id
  http_method   = "PUT"
  authorization = "NONE"
}

resource "aws_api_gateway_integration" "update_memo_integration" {
  rest_api_id             = aws_api_gateway_rest_api.memos_api.id
  resource_id             = aws_api_gateway_resource.memo_id.id
  http_method             = aws_api_gateway_method.update_memo.http_method
  integration_http_method = "POST"
  type                    = "AWS_PROXY"
  uri                     = aws_lambda_function.update_memo_lambda.invoke_arn
}

# DELETE /memos/{id}
resource "aws_api_gateway_method" "delete_memo" {
  rest_api_id   = aws_api_gateway_rest_api.memos_api.id
  resource_id   = aws_api_gateway_resource.memo_id.id
  http_method   = "DELETE"
  authorization = "NONE"
}

resource "aws_api_gateway_integration" "delete_memo_integration" {
  rest_api_id             = aws_api_gateway_rest_api.memos_api.id
  resource_id             = aws_api_gateway_resource.memo_id.id
  http_method             = aws_api_gateway_method.delete_memo.http_method
  integration_http_method = "POST"
  type                    = "AWS_PROXY"
  uri                     = aws_lambda_function.delete_memo_lambda.invoke_arn
}

resource "aws_api_gateway_deployment" "memos_deployment" {
  depends_on = [
    aws_api_gateway_integration.post_memos_integration,
    aws_api_gateway_integration.get_memos_integration,
    aws_api_gateway_integration.get_memo_integration,
    aws_api_gateway_integration.update_memo_integration,
    aws_api_gateway_integration.delete_memo_integration
  ]

  rest_api_id = aws_api_gateway_rest_api.memos_api.id
}

resource "aws_api_gateway_stage" "prod" {
  deployment_id = aws_api_gateway_deployment.memos_deployment.id
  rest_api_id   = aws_api_gateway_rest_api.memos_api.id
  stage_name    = "prod"
}
