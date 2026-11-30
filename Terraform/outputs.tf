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