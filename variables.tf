# ============================================
# Variables — configurable values
# ============================================
# Change these to match your existing infrastructure.
# The cluster and service names come from your terraform-infra project.

variable "aws_region" {
  description = "AWS region where your ECS infrastructure lives"
  type        = string
  default     = "us-east-2"
}

variable "app_name" {
  description = "Name prefix for all monitoring resources"
  type        = string
  default     = "job-tracker-tf"
}

variable "ecs_cluster_name" {
  description = "Name of the existing ECS cluster to monitor"
  type        = string
  default     = "job-tracker-tf-cluster"
}

variable "ecs_service_name" {
  description = "Name of the existing ECS service to monitor"
  type        = string
  default     = "job-tracker-tf-service"
}

variable "log_group_name" {
  description = "CloudWatch log group for the ECS task"
  type        = string
  default     = "/ecs/job-tracker-tf"
}

variable "alert_email" {
  description = "Email address to receive alarm notifications"
  type        = string
  default     = "enoch.enagbem@gmail.com"
}

variable "cpu_threshold" {
  description = "CPU utilization percentage that triggers an alarm"
  type        = number
  default     = 80
}

variable "memory_threshold" {
  description = "Memory utilization percentage that triggers an alarm"
  type        = number
  default     = 80
}
