# RDS instance ID
output "db_instance_id" {
  description = "The ID of the RDS instance"
  value       = aws_db_instance.rds.id
}

# RDS endpoint (host)
output "db_endpoint" {
  description = "The endpoint (hostname) of the RDS instance"
  value       = aws_db_instance.rds.endpoint
}

# RDS private IP
output "db_private_ip" {
  description = "The private IP address of the RDS instance"
  value       = aws_db_instance.rds.address
}

# DB subnet group name
output "db_subnet_group_name" {
  description = "Name of the RDS DB subnet group"
  value       = aws_db_subnet_group.db_subnet_group.name
}

# Secrets Manager ARN
output "db_secret_arn" {
  description = "The ARN of the AWS Secrets Manager secret containing DB credentials"
  value       = data.aws_secretsmanager_secret.db_secret.arn
}
