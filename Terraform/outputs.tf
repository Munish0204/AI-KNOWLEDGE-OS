output "instance_id" {
  description = "EC2 Instance ID"
  value       = module.ec2.instance_id
}

output "public_ip" {
  description = "EC2 Public IP"
  value       = module.ec2.public_ip
}

output "private_ip" {
  description = "EC2 Private IP"
  value       = module.ec2.private_ip
}

output "availability_zone" {
  description = "EC2 Availability Zone"
  value       = module.ec2.availability_zone
}


output "server_2_instance_id" {
  value = module.ec2_second.instance_id
}

output "server_2_public_ip" {
  value = module.ec2_second.public_ip
}

output "server_2_private_ip" {
  value = module.ec2_second.private_ip
}

output "server_2_availability_zone" {
  value = module.ec2_second.availability_zone
}


output "alb_dns_name" {
  description = "DNS name of the Application Load Balancer"
  value       = module.alb.alb_dns_name
}

output "alb_arn" {
  description = "ARN of the Application Load Balancer"
  value       = module.alb.alb_arn
}

output "frontend_target_group_arn" {
  description = "Frontend target group ARN"
  value       = module.alb.frontend_target_group_arn
}

output "backend_target_group_arn" {
  description = "Backend target group ARN"
  value       = module.alb.backend_target_group_arn
}