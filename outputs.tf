output "id" {
  description = "The ID of the REST API"
  value       = module.api-gateway.id
}

output "root_resource_id" {
  description = "The resource ID of the REST API's root"
  value       = module.api-gateway.root_resource_id
}

output "created_date" {
  description = "The date the REST API was created"
  value       = module.api-gateway.created_date
}

output "execution_arn" {
  description = <<EOF
    The execution ARN part to be used in lambda_permission's source_arn when allowing API Gateway to invoke a Lambda 
    function, e.g., arn:aws:execute-api:eu-west-2:123456789012:z4675bid1j, which can be concatenated with allowed stage, 
    method and resource path.The ARN of the Lambda function that will be executed.
    EOF
  value       = module.api-gateway.execution_arn
}

output "arn" {
  description = "The ARN of the REST API"
  value       = module.api-gateway.arn
}

output "invoke_url" {
  description = "The URL to invoke the REST API"
  value       = module.api-gateway.invoke_url
}

output "stage_arn" {
  description = "The ARN of the gateway stage"
  value       = module.api-gateway.stage_arn
}

output "log_group_name" {
  description = "The ARN of the Cloudwatch log group"
  value       = module.api-gateway.log_group_name
}