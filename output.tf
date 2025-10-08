# ----------------------------
# EC2 Outputs
# ----------------------------
output "ec2_public_ip" {
  description = "Public IP address of the EC2 instance"
  value       = module.compute.public_ip
}

output "ec2_private_ip" {
  description = "Private IP address of the EC2 instance"
  value       = module.compute.private_ip
}

# ----------------------------
# RDS Outputs
# ----------------------------
output "db_endpoint" {
  description = "RDS endpoint (hostname) for the EpicBook database"
  value       = module.database.db_endpoint
}

output "db_instance_id" {
  description = "The ID of the RDS instance"
  value       = module.database.db_instance_id
}

# ----------------------------
# Network Outputs (from network module)
# ----------------------------
output "db_subnet_ids" {
  value = module.network.db_subnet_ids
}

output "public_subnet_id" {
  value = module.network.public_subnet_id
}

output "public_sg_id" {
  value = module.network.public_sg_id
}

output "db_sg_id" {
  value = module.network.db_sg_id
}

output "vpc_id" {
  value = module.network.vpc_id
}
