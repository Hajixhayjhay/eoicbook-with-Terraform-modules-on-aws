# ----------------------------
# Project / Environment
# ----------------------------
variable "project_name" {
  description = "The name of the project"
  type        = string
}

variable "environment" {
  description = "Environment name (dev/prod)"
  type        = string
}

# ----------------------------
# Network / VPC
# ----------------------------
variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
}

variable "public_subnet_cidr" {
  description = "CIDR block for the public subnet (EC2)"
  type        = string
}

variable "db_subnet_cidr_1" {
  description = "CIDR block for the first private DB subnet"
  type        = string
}

variable "db_subnet_cidr_2" {
  description = "CIDR block for the second private DB subnet"
  type        = string
}

variable "allowed_cidr" {
  description = "Allowed CIDR for SSH / public access"
  type        = string
}

# ----------------------------
# EC2 / Compute
# ----------------------------
variable "ami_id" {
  description = "AMI ID for the EC2 instance"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}

variable "key_name" {
  description = "Name of the key pair for EC2 SSH access"
  type        = string
}

# ----------------------------
# Database / RDS
# ----------------------------
variable "db_instance_class" {
  description = "RDS instance class"
  type        = string
}

# ----------------------------
# AWS / Secrets Manager
# ----------------------------
variable "db_secret_name" {
  description = "Name of the AWS Secrets Manager secret containing DB credentials"
  type        = string
}

variable "region" {
  description = "AWS region where resources and Secrets Manager are located"
  type        = string
}

variable "iam_instance_profile" {
  description = "IAM instance profile for EC2 to access Secrets Manager"
  type        = string
  default     = null
}
