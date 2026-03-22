resource "aws_lambda_function" "create_memo_lambda" {
  filename         = data.archive_file.lambda_zip.output_path
  function_name    = "create_memo_function"
  role             = aws_iam_role.iam_for_lambda.arn
  handler          = "create_memo.lambda_handler"
  source_code_hash = data.archive_file.lambda_zip.output_base64sha256
  runtime          = "python3.13"
}

resource "aws_lambda_function" "get_memos_lambda" {
  filename         = data.archive_file.lambda_zip.output_path
  function_name    = "get_memos_function"
  role             = aws_iam_role.iam_for_lambda.arn
  handler          = "get_memos.lambda_handler"
  source_code_hash = data.archive_file.lambda_zip.output_base64sha256
  runtime          = "python3.13"
}

resource "aws_lambda_function" "get_memo_lambda" {
  filename         = data.archive_file.lambda_zip.output_path
  function_name    = "get_memo_function"
  role             = aws_iam_role.iam_for_lambda.arn
  handler          = "get_memo.lambda_handler"
  source_code_hash = data.archive_file.lambda_zip.output_base64sha256
  runtime          = "python3.13"
}

resource "aws_lambda_function" "update_memo_lambda" {
  filename         = data.archive_file.lambda_zip.output_path
  function_name    = "update_memo_function"
  role             = aws_iam_role.iam_for_lambda.arn
  handler          = "update_memo.lambda_handler"
  source_code_hash = data.archive_file.lambda_zip.output_base64sha256
  runtime          = "python3.13"
}

resource "aws_lambda_function" "delete_memo_lambda" {
  filename         = data.archive_file.lambda_zip.output_path
  function_name    = "delete_memo_function"
  role             = aws_iam_role.iam_for_lambda.arn
  handler          = "delete_memo.lambda_handler"
  source_code_hash = data.archive_file.lambda_zip.output_base64sha256
  runtime          = "python3.13"
}

resource "aws_lambda_permission" "allow_apigw_create_memo" {
  statement_id  = "AllowExecutionFromAPIGatewayCreateMemo"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.create_memo_lambda.function_name
  principal     = "apigateway.amazonaws.com"
  source_arn    = "${aws_api_gateway_rest_api.memos_api.execution_arn}/*/*"
}

resource "aws_lambda_permission" "allow_apigw_get_memos" {
  statement_id  = "AllowExecutionFromAPIGatewayGetMemos"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.get_memos_lambda.function_name
  principal     = "apigateway.amazonaws.com"
  source_arn    = "${aws_api_gateway_rest_api.memos_api.execution_arn}/*/*"
}

resource "aws_lambda_permission" "allow_apigw_get_memo" {
  statement_id  = "AllowExecutionFromAPIGatewayGetMemo"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.get_memo_lambda.function_name
  principal     = "apigateway.amazonaws.com"
  source_arn    = "${aws_api_gateway_rest_api.memos_api.execution_arn}/*/*"
}

resource "aws_lambda_permission" "allow_apigw_update_memo" {
  statement_id  = "AllowExecutionFromAPIGatewayUpdateMemo"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.update_memo_lambda.function_name
  principal     = "apigateway.amazonaws.com"
  source_arn    = "${aws_api_gateway_rest_api.memos_api.execution_arn}/*/*"
}

resource "aws_lambda_permission" "allow_apigw_delete_memo" {
  statement_id  = "AllowExecutionFromAPIGatewayDeleteMemo"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.delete_memo_lambda.function_name
  principal     = "apigateway.amazonaws.com"
  source_arn    = "${aws_api_gateway_rest_api.memos_api.execution_arn}/*/*"
}
