# EC2 instance ID
output "instance_id" {
  description = "The ID of the EC2 instance"
  value       = aws_instance.epicbook.id
}

# EC2 public IP (useful since it's in a public subnet)
output "public_ip" {
  description = "Public IP address of the EC2 instance"
  value       = aws_instance.epicbook.public_ip
}

# EC2 private IP
output "private_ip" {
  description = "Private IP address of the EC2 instance"
  value       = aws_instance.epicbook.private_ip
}

# EC2 public DNS
output "public_dns" {
  description = "Public DNS of the EC2 instance"
  value       = aws_instance.epicbook.public_dns
}
