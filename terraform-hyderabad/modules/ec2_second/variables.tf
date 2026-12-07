variable "app_security_group_id" {
  description = "Application security group ID"
  type        = string
}

variable "subnet_id" {
  description = "Public subnet ID for second EC2 instance"
  type        = string
}

variable "iam_instance_profile_name" {
  description = "IAM instance profile name for the EC2 instance"
  type        = string
}