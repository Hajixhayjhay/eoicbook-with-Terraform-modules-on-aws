# Project name
variable "project_name" {
  description = "The name of the project"
  type        = string
}

# Environment (dev/prod)
variable "environment" {
  description = "The environment (dev/prod)"
  type        = string
}

# DB instance class (e.g., db.t3.micro)
variable "db_instance_class" {
  description = "The RDS instance class"
  type        = string
  default     = "db.t3.micro"
}

# Private subnet IDs for RDS
variable "private_subnet_ids" {
  description = "List of private subnet IDs for the RDS instance"
  type        = list(string)
}

# DB security group ID
variable "db_security_group_id" {
  description = "Security group ID for the RDS instance"
  type        = string
}

# Secrets Manager secret name (stores DB credentials)
variable "db_secret_name" {
  description = "Name of the AWS Secrets Manager secret containing DB credentials"
  type        = string
}
