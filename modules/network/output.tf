output "db_subnet_ids" {
  value = [aws_subnet.db_subnet_1.id, aws_subnet.db_subnet_2.id]
}

output "public_subnet_id" {
  value = aws_subnet.public_subnet.id
}

output "public_sg_id" {
  value = aws_security_group.public_sg.id
}

output "db_sg_id" {
  value = aws_security_group.db_sg.id
}

output "vpc_id" {
  value = aws_vpc.vpc.id
}
