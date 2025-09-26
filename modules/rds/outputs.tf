output "db_endpoint" {
  value = aws_db_instance.primary.endpoint
}

output "db_replica_endpoint" {
  value = aws_db_instance.read_replica.endpoint
}
