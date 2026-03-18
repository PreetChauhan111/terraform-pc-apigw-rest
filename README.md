# terraform-pc-apigw-rest

Terraform wrapper module for provisioning an AWS API Gateway REST API using the [cloudposse/api-gateway/aws](https://registry.terraform.io/modules/cloudposse/api-gateway/aws/latest) module.

## Usage

```hcl
module "api-gateway" {
  source  = "cloudposse/api-gateway/aws"
  version = "0.9.0"

  openapi_config           = var.openapi_config
  endpoint_type            = var.endpoint_type
  vpc_endpoints            = var.vpc_endpoints
  logging_level            = var.logging_level
  metrics_enabled          = var.metrics_enabled
  xray_tracing_enabled     = var.xray_tracing_enabled
  data_trace_enabled       = var.data_trace_enabled
  access_log_format        = var.access_log_format
  rest_api_policy          = var.rest_api_policy
  private_link_target_arns = var.private_link_target_arns
  iam_tags_enabled         = var.iam_tags_enabled
  permissions_boundary     = var.permissions_boundary
  stage_name               = var.stage_name
  throttling_burst_limit   = var.throttling_burst_limit
  throttling_rate_limit    = var.throttling_rate_limit
}
```

## Requirements

| Name | Version |
|------|---------|
| terraform | >= 1.0 |
| aws | >= 4.0 |

## Providers

| Name | Version |
|------|---------|
| aws | >= 4.0 |

## Modules

| Name | Source | Version |
|------|--------|---------|
| api-gateway | cloudposse/api-gateway/aws | 0.9.0 |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|----------|
| openapi_config | The OpenAPI specification for the API | `any` | `{}` | no |
| endpoint_type | The type of the endpoint. One of - PUBLIC, PRIVATE, REGIONAL | `string` | `"REGIONAL"` | no |
| vpc_endpoints | List of VPC Endpoint IDs to attach to the API Gateway | `list(string)` | `null` | no |
| logging_level | The logging level of the API. One of - OFF, INFO, ERROR | `string` | `"INFO"` | no |
| metrics_enabled | A flag to indicate whether to enable metrics collection | `bool` | `false` | no |
| xray_tracing_enabled | A flag to indicate whether to enable X-Ray tracing | `bool` | `false` | no |
| data_trace_enabled | Whether data trace logging is enabled for this method | `bool` | `false` | no |
| access_log_format | The format of the access log file | `string` | see variables.tf | no |
| rest_api_policy | The IAM policy document for the API | `string` | `null` | no |
| private_link_target_arns | A list of target ARNs for VPC Private Link | `list(string)` | `[]` | no |
| iam_tags_enabled | Enable/disable tags on IAM roles and policies | `string` | `true` | no |
| permissions_boundary | ARN of the policy used to set the permissions boundary for the IAM role | `string` | `""` | no |
| stage_name | The name of the stage | `string` | `""` | no |
| throttling_burst_limit | The API request burst limit | `number` | `-1` | no |
| throttling_rate_limit | The API request rate limit | `number` | `-1` | no |

## Outputs

| Name | Description |
|------|-------------|
| id | The ID of the REST API |
| root_resource_id | The resource ID of the REST API's root |
| created_date | The date the REST API was created |
| execution_arn | The execution ARN part used in lambda_permission's source_arn |
| arn | The ARN of the REST API |
| invoke_url | The URL to invoke the REST API |
| stage_arn | The ARN of the gateway stage |
| log_group_name | The name of the CloudWatch log group |

## References

- [cloudposse/api-gateway/aws on Terraform Registry](https://registry.terraform.io/modules/cloudposse/api-gateway/aws/latest)
- [AWS API Gateway REST API Documentation](https://docs.aws.amazon.com/apigateway/latest/developerguide/apigateway-rest-api.html)
