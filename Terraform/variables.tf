variable "ami_id" {
  description = "Ubuntu AMI ID for Mumbai region"
  type        = string
  default     = "ami-0307c6c34fef17219"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}