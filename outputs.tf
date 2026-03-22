output "api_base_url" {
  value = "${aws_api_gateway_stage.prod.invoke_url}"
}

output "memos_url" {
  value = "${aws_api_gateway_stage.prod.invoke_url}/memos"
}
