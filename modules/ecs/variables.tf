variable "aws_account_id" {
  type        = string
  description = "The AWS account the services are being run in."
}

variable "aws_region" {
  type        = string
  description = "The AWS region the services are being run in."
}

variable "aws_partition" {
  type        = string
  description = "The AWS partition the services are being run in."
}

variable "suffix" {
  type = string
}

variable "backend_image" {
  type        = string
  description = "The image to use for the server, drain and VCS gateway services."
}

variable "backend_image_tag" {
  type        = string
  description = "The ECR image tag to use for the server and drain services."
}

variable "admin_username" {
  type        = string
  description = "The admin username for the initial setup. Can be set to an empty string after the initial setup."
  sensitive   = true
}

variable "admin_password" {
  type        = string
  description = "The admin password for the initial setup. Can be set to an empty string after the initial setup."
  sensitive   = true
}

variable "server_container_definition" {
  type        = string
  description = "The default container definition for the server service. If empty, a default container definition will be used."
}

variable "server_desired_count" {
  type        = number
  description = "The desired count of the server service."
}

variable "drain_container_definitions" {
  type        = string
  description = "The container definitions for the drain service. If empty, a default container definition will be used."
}

variable "drain_desired_count" {
  type        = number
  description = "The desired count of the drain service."
}

variable "vcs_gateway_domain" {
  type        = string
  description = "The domain of the VCS Gateway service. This should be the domain name without the protocol, for example vcs-gateway.example.com, not https://vcs-gateway.example.com."
}

variable "vcs_gateway_security_group_id" {
  type        = string
  description = "The security group ID for the VCS gateway service."
}

variable "vcs_gateway_desired_count" {
  type        = number
  description = "The desired count of the VCS gateway service."
}

variable "vcs_gateway_external_port" {
  type        = number
  description = "The external port for the VCS gateway service. This is the port that remote agents will connect to."
}

variable "vcs_gateway_internal_port" {
  type        = number
  description = "The internal port for the VCS gateway service. This is the port that the VCS gateway will listen on internally."
}

variable "vcs_gateway_target_group_arn" {
  type        = string
  description = "The ARN of the target group for the VCS gateway service."
}

variable "vcs_gateway_log_configuration" {
  type        = any
  description = "The log configuration for the VCS gateway service. See https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_LogConfiguration.html for the definition."
}

variable "vcs_gateway_container_definition" {
  type        = string
  description = "The default container definition for the VCS gateway service. If empty, a default container definition will be used."
}

variable "vcs_gateway_cpu" {
  type        = number
  description = "The CPU units to allocate to the VCS gateway service."
}

variable "vcs_gateway_memory" {
  type        = number
  description = "The memory to allocate to the VCS gateway service."
}

variable "drain_security_group" {
  type        = string
  description = "The security group to attach to the drain service."
}

variable "drain_concurrency_async_jobs" {
  type        = number
  description = "Number of concurrent receivers for the async-jobs queue per drain pod."
}

variable "drain_concurrency_async_jobs_fifo" {
  type        = number
  description = "Number of concurrent receivers for the async-jobs.fifo queue per drain pod."
}

variable "drain_concurrency_cronjobs" {
  type        = number
  description = "Number of concurrent receivers for the cronjobs queue per drain pod."
}

variable "drain_concurrency_dlq" {
  type        = number
  description = "Number of concurrent receivers for the DLQ queue per drain pod."
}

variable "drain_concurrency_dlq_fifo" {
  type        = number
  description = "Number of concurrent receivers for the DLQ FIFO queue per drain pod."
}

variable "drain_concurrency_events" {
  type        = number
  description = "Number of concurrent receivers for the events-inbox queue per drain pod."
}

variable "drain_concurrency_iot" {
  type        = number
  description = "Number of concurrent receivers for the IoT queue per drain pod."
}

variable "drain_concurrency_webhooks" {
  type        = number
  description = "Number of concurrent receivers for the webhooks queue per drain pod."
}

variable "server_security_group" {
  type        = string
  description = "The security group to attach to the server service."
}

variable "subnets" {
  type        = list(string)
  description = "The subnets to attach to the ECS services."
}

variable "drain_cpu" {
  type        = number
  description = "The CPU units to allocate to the drain service."
}

variable "server_cpu" {
  type        = number
  description = "The CPU units to allocate to the server service."
}

variable "drain_memory" {
  type        = number
  description = "The memory to allocate to the drain service."
}

variable "server_memory" {
  type        = number
  description = "The memory to allocate to the server service."
}

variable "cpu_architecture" {
  type        = string
  description = "The CPU architecture of the Fargate tasks, or null for the Fargate default."
  default     = null
}

variable "execution_role_arn" {
  type        = string
  description = "The ARN of the ECS execution role."
}

variable "server_role_arn" {
  type        = string
  description = "The ARN of the server ECS task role."
}

variable "drain_role_arn" {
  type        = string
  description = "The ARN of the drain ECS task role."
}

variable "server_target_group_arn" {
  type        = string
  description = "The ARN of the server target group. Null when the module-managed server load balancer is disabled."
  default     = null
}

variable "mqtt_server_target_group_arn" {
  type        = string
  description = "The ARN of the MQTT server target group."
}

variable "byo_server_target_group_arns" {
  type        = list(string)
  description = "The ARNs of the server service BYO target groups. This makes server service register into additional target group(s), which can be used with custom load balancers and thus allow more flexible routing"
}

variable "server_port" {
  type        = number
  description = "The port the server service listens on."
}

variable "mqtt_broker_port" {
  type        = number
  description = "The port the MQTT broker service listens on."
}

variable "server_domain" {
  type        = string
  description = "The domain of the server service. This should be the domain name without the protocol, for example spacelift.example.com, not https://spacelift.example.com."
  validation {
    condition     = !startswith(var.server_domain, "http://") && !startswith(var.server_domain, "https://")
    error_message = "server_domain should not include a protocol ('http://' or 'https://')"
  }
}

variable "mqtt_broker_endpoint" {
  type        = string
  description = "The endpoint of the MQTT broker service."
}

variable "encryption_type" {
  type        = string
  description = "The type of encryption to use for the server service."

  validation {
    condition     = contains(["kms", "rsa"], var.encryption_type)
    error_message = "encryption_type must be one of 'kms' or 'rsa'"
  }
}

variable "rsa_private_key" {
  type        = string
  description = "The b64 encoded RSA private key to use for encryption. Required if encryption_type is 'rsa'."
}

variable "kms_encryption_key_arn" {
  type        = string
  description = "The KMS encryption key ID to use for encryption. Required if encryption_type is 'kms'."
}

variable "kms_signing_key_arn" {
  type        = string
  description = "The ARN of the KMS key to use for signing JWT tokens. Required if encryption_type is 'kms'."
}

variable "deliveries_bucket_name" {
  type        = string
  description = "The name of the deliveries S3 bucket."
}

variable "deliveries_bucket_arn" {
  type        = string
  description = "The ARN of the deliveries S3 bucket."
}

variable "large_queue_messages_bucket_name" {
  type        = string
  description = "The name of the large queue messages S3 bucket."
}

variable "large_queue_messages_bucket_arn" {
  type        = string
  description = "The ARN of the large queue messages S3 bucket."
}

variable "modules_bucket_name" {
  type        = string
  description = "The name of the modules S3 bucket."
}

variable "modules_bucket_arn" {
  type        = string
  description = "The ARN of the modules S3 bucket."
}

variable "policy_inputs_bucket_name" {
  type        = string
  description = "The name of the policy inputs S3 bucket."
}

variable "policy_inputs_bucket_arn" {
  type        = string
  description = "The ARN of the policy inputs S3 bucket."
}

variable "run_logs_bucket_name" {
  type        = string
  description = "The name of the run logs S3 bucket."
}

variable "run_logs_bucket_arn" {
  type        = string
  description = "The ARN of the run logs S3 bucket."
}

variable "run_observability_bucket_name" {
  type        = string
  description = "The name of the run observability S3 bucket."
}

variable "run_observability_bucket_arn" {
  type        = string
  description = "The ARN of the run observability S3 bucket."
}

variable "metadata_bucket_name" {
  type        = string
  description = "The name of the metadata S3 bucket."
}

variable "metadata_bucket_arn" {
  type        = string
  description = "The ARN of the metadata S3 bucket."
}

variable "states_bucket_name" {
  type        = string
  description = "The name of the states S3 bucket."
}

variable "states_bucket_arn" {
  type        = string
  description = "The ARN of the states S3 bucket."
}

variable "user_uploaded_workspaces_bucket_name" {
  type        = string
  description = "The name of the user uploaded workspaces S3 bucket."
}

variable "user_uploaded_workspaces_bucket_arn" {
  type        = string
  description = "The ARN of the user uploaded workspaces S3 bucket."
}

variable "workspace_bucket_name" {
  type        = string
  description = "The name of the workspace S3 bucket."
}

variable "workspace_bucket_arn" {
  type        = string
  description = "The ARN of the workspace S3 bucket."
}

variable "uploads_bucket_name" {
  type        = string
  description = "The name of the uploads S3 bucket."
}

variable "uploads_bucket_arn" {
  type        = string
  description = "The ARN of the uploads S3 bucket."
}

variable "uploads_bucket_url" {
  type        = string
  description = "The URL of the uploads S3 bucket."
}

variable "license_token" {
  type        = string
  description = "The license token for selfhosted, issued by Spacelift. Saved using write-only attribute to prevent storage in state file. Secret versions are automatically managed."
  sensitive   = true
}

variable "registry_credentials" {
  type = object({
    username = string
    password = string
  })
  description = "Username and password for the registry that hosts backend_image. Saved using write-only attribute to prevent storage in state file. Null when not needed."
  sensitive   = true
}

variable "byo_registry_credentials_secret" {
  type = object({
    arn = string
  })
  description = "An existing Secrets Manager secret with the registry credentials for backend_image. Null when not needed."
}

variable "shared_secrets" {
  # We use an object instead just a string, so that if the arn isn't known yet it won't
  # cause errors when we have a count tha checks if it is null.
  #
  # In OpenTofu 1.13, the caller could use `assumenotnull`
  type        = object({ arn = string })
  description = <<-EOT
    If non-null, the arn for a Secrets Manager secret that contains shared secrets used by the services.

    This MUST contain a LICENSE_TOKEN value containing the license token. It MAY contain a DD_API_KEY value containing the datadog api key
    and/or AOT_CONFIG_CONTENT value cntaining the OpenTelemetry configuration.

    If supplied, then var.license_token, var.datadog_api_key, and var.otel_config.config_content will be ignored.

    The arn can also be referenced in var.sensitive_env_vars without also needing to add it to var.secrets_manager_secret_arns.
  EOT
  default     = null
}

variable "observability_vendor" {
  type        = string
  description = "The observability vendor to use for metrics and logs."
  validation {
    condition     = contains(["AWS", "Datadog", "OpenTelemetry", "Disabled"], var.observability_vendor)
    error_message = "observability_vendor must be one of 'AWS', 'Datadog', 'OpenTelemetry', or 'Disabled'"
  }
}

variable "server_log_configuration" {
  type        = any
  description = "The log configuration for the server service. See https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_LogConfiguration.html for the definition."
}

variable "drain_log_configuration" {
  type        = any
  description = "The log configuration for the drain service. See https://docs.aws.amazon.com/AmazonECS/latest/APIReference/API_LogConfiguration.html for the definition."
}

variable "launcher_image" {
  type        = string
  description = "The ECR image URL to use for the launcher service. Example: 123456789012.dkr.ecr.us-west-2.amazonaws.com/spacelift-launcher"
}

variable "launcher_image_tag" {
  type        = string
  description = "The ECR image tag to use for the launcher service. Example: v1.0.0"
}

variable "kms_key_arn" {
  type        = string
  description = "The ARN of the KMS key used for encrypting AWS resources (ECR, S3, etc.)."
}

variable "ecs_service_az_rebalancing_enabled" {
  type        = bool
  description = "Enables automatic rebalancing of ECS service tasks across Availability Zones to maintain high availability and even task distribution without manual intervention. Enabled by default."
}

variable "server_service_name" {
  type        = string
  description = "The name of the server ECS service. Defaults to 'server'."
}

variable "drain_service_name" {
  type        = string
  description = "The name of the drain ECS service. Defaults to 'drain'."
}

variable "vcs_gateway_service_name" {
  type        = string
  description = "The name of the VCS gateway ECS service. Defaults to 'vcs-gateway'."
}

variable "additional_env_vars" {
  type = list(object({
    name  = string
    value = string
  }))
  description = "Additional environment variables to pass to the containers."
}

variable "sensitive_env_vars" {
  type = list(object({
    name      = string
    valueFrom = string
  }))
  description = "Sensitive environment variables to pass to the containers. It is directly passed to the 'secrets' field of the container definition."
}

variable "secrets_manager_secret_arns" {
  type        = list(string)
  description = "A list of Secret Manager secret ARNs that the ECS tasks should have access to. This is used to create an execution policy that allows the ECS tasks to access the secrets."
}

variable "enable_automatic_usage_data_reporting" {
  type        = bool
  description = "Enable automatic usage data reporting."
}

variable "mqtt_broker_type" {
  type        = string
  description = "The type of MQTT broker to use (builtin or iotcore)."
}

variable "sqs_queues" {
  type = object({
    # ARNs for IAM policies
    deadletter      = string
    deadletter_fifo = string
    async_jobs      = string
    events_inbox    = string
    async_jobs_fifo = string
    cronjobs        = string
    webhooks        = string
    iot             = string
    # URLs for environment variables
    deadletter_url      = string
    deadletter_fifo_url = string
    async_jobs_url      = string
    events_inbox_url    = string
    async_jobs_fifo_url = string
    cronjobs_url        = string
    webhooks_url        = string
    iot_url             = string
  })
  description = "A map of SQS queue ARNs and URLs, in case the queue type is SQS."
}

variable "iot_topic" {
  type        = string
  description = "The IoT topic when AWS IoT is used as a message broker."
}

variable "enable_datadog_agent_sidecar" {
  type        = bool
  description = "Enable Datadog agent sidecar container for APM and metrics collection."
}

variable "datadog_api_key" {
  type        = string
  description = "Datadog API key. Required if enable_datadog_agent_sidecar is true."
  sensitive   = true
}

variable "datadog_agent_config" {
  type = object({
    image             = string
    site              = optional(string, "datadoghq.com")
    tags              = optional(list(string), [])
    log_configuration = optional(any)
    additional_env_vars = optional(list(object({
      name  = string
      value = string
    })), [])
  })
  description = "Configuration for the Datadog agent sidecar container. Required if enable_datadog_agent_sidecar is true. The agent uses standard ports: 8125 (StatsD) and 8126 (APM traces). Set log_configuration to enable CloudWatch logging for debugging."
}

variable "enable_otel_sidecar" {
  type        = bool
  description = "Enable OpenTelemetry Collector sidecar for traces and metrics."
}

variable "otel_config" {
  type = object({
    image = optional(string, "public.ecr.aws/aws-observability/aws-otel-collector:v0.46.0")
    # Available config files: https://github.com/aws-observability/aws-otel-collector/tree/v0.46.0/config/ecs
    config_file       = optional(string, "/etc/ecs/ecs-default-config.yaml")
    config_content    = optional(string) # Custom OTEL config content. If provided, takes precedence over config_file and is stored in Secrets Manager.
    log_configuration = optional(any)
    additional_env_vars = optional(list(object({
      name  = string
      value = string
    })), [])
  })
  description = "Configuration for the OpenTelemetry Collector sidecar. The collector uses standard ports: 2000 (X-Ray UDP), 4317 (OTLP gRPC), and 4318 (OTLP HTTP). Set log_configuration to enable CloudWatch logging for debugging."
}

variable "rds_iam_auth" {
  type = object({
    cluster_resource_id = string
    db_username         = string
  })
  description = "Grants the task roles rds-db:connect on the given database user. Null keeps password authentication."
}

variable "flows" {
  type = object({
    domain            = string
    organization_name = string
    admin_email       = string
    admin_login       = bool
    bucket_name       = string
    kms_key_arn       = string
    security_group_id = string
    image             = string
    log_configuration = any

    gateway_internal_network_cidr = string
    additional_env_vars = list(object({
      name  = string
      value = string
    }))
    sensitive_env_vars = list(object({
      name      = string
      valueFrom = string
    }))

    server_cpu               = number
    server_memory            = number
    server_desired_count     = number
    worker_cpu               = number
    worker_memory            = number
    worker_desired_count     = number
    gateway_cpu              = number
    gateway_memory           = number
    gateway_desired_count    = number
    port                     = number
    gateway_internal_port    = number
    server_target_group_arn  = string
    gateway_target_group_arn = string
  })
  description = "Spacelift Flows settings. Null when Flows is not deployed, and then nothing is created for it."
}

variable "flows_secrets" {
  type = object({
    database_url   = string
    admin_password = string
  })
  description = "The sensitive part of the Spacelift Flows settings. Null when Flows is not deployed. Stored in Secrets Manager with a write-only attribute."
  sensitive   = true
}
