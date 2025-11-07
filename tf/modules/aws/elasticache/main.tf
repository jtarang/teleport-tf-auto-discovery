resource "aws_elasticache_serverless_cache" "serverless_elasticache" {
  name        = var.cache_name
  description = var.description
  engine      = var.engine

  # Optionally configure endpoint access
  major_engine_version = var.major_engine_version
  daily_snapshot_time  = var.daily_snapshot_time

  security_group_ids = var.security_group_ids
  subnet_ids         = var.subnet_ids

  tags = var.tags
}
