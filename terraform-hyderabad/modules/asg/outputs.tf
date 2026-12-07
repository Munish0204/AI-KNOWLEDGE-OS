
output "launch_template_id" {
  description = "Task 7 Launch Template ID"
  value       = aws_launch_template.this.id
}

output "launch_template_latest_version" {
  description = "Latest Launch Template version"
  value       = aws_launch_template.this.latest_version
}
