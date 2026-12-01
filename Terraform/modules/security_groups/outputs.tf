
output "alb_security_group_id" {
  description = "ALB security group ID"
  value       = aws_security_group.alb.id
}

output "app_security_group_id" {
  description = "Application EC2 security group ID"
  value       = aws_security_group.app.id
}
