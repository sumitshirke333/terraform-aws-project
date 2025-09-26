output "vpc_id" {
  description = "VPC ID"
  value       = module.vpc.vpc_id
}

output "public_subnets" {
  description = "Public Subnet IDs"
  value       = module.subnets.public_subnet_ids
}

output "private_subnets" {
  description = "Private Subnet IDs"
  value       = module.subnets.private_subnet_ids
}

output "db_endpoint" {
  description = "Primary DB Endpoint"
  value       = module.rds.db_endpoint
}

output "db_read_replica_endpoint" {
  description = "Read Replica DB Endpoint"
  value       = module.rds.db_replica_endpoint
}
