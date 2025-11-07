variable "subnet_ids" {
  description = "List of VPC subnet IDs for the serverless ElastiCache cache"
  type        = list(string)
}

variable "security_group_ids" {
  description = "List of security group IDs to attach to the serverless ElastiCache cache"
  type        = list(string)
}

variable "engine" {
  description = "Cache engine to use (e.g., redis)"
  type        = string
}

variable "major_engine_version" {
  description = "Major engine version for the serverless cache"
  type        = string
}

variable "cache_name" {
  description = "Name to assign to the serverless cache"
  type        = string
}

variable "description" {
  description = "Description for the serverless cache"
  type        = string
  default     = "Serverless Redis cache for Teleport Discovery"
}

variable "daily_snapshot_time" {
  description = "Daily snapshot time (UTC) for the serverless cache"
  type        = string
}

variable "snapshot_retention_limit" {
  description = "Number of daily snapshots to retain for serverless cache"
  type        = number
}

variable "tags" {
  description = "Map of additional tags to apply to the serverless cache"
  type        = map(string)
  default     = {}
}
