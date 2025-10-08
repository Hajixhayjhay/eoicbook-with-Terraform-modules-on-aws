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

# AMI ID for Ubuntu 22.04 LTS
variable "ami_id" {
  description = "AMI ID to use for the EC2 instance"
  type        = string
}

# EC2 instance type (must be provided via tfvars)
variable "instance_type" {
  description = "EC2 instance type (e.g., t2.micro, t3.small)"
  type        = string
}

# Subnet ID (public subnet)
variable "subnet_id" {
  description = "Subnet ID where EC2 will be launched"
  type        = string
}

# Security group IDs (list)
variable "sg_ids" {
  description = "List of security group IDs to assign to EC2"
  type        = list(string)
}

# SSH Key name
variable "key_name" {
  description = "Name of the existing AWS key pair for SSH access"
  type        = string
}

# Optional: IAM instance profile for Secrets Manager access
variable "iam_instance_profile" {
  description = "IAM instance profile name for EC2 (needed to read Secrets Manager)"
  type        = string
  default     = null
}

# AWS Region
variable "region" {
  description = "AWS region for EC2 and other resources"
  type        = string
}

# Secrets Manager secret name for DB credentials
variable "db_secret_name" {
  description = "Name of the Secrets Manager secret containing DB credentials"
  type        = string
}