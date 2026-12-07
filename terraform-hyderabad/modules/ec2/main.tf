
resource "aws_instance" "this" {
  ami           = var.ami_id
  instance_type = var.instance_type
  subnet_id     = var.subnet_id

  vpc_security_group_ids = [
    var.app_security_group_id
  ]

  iam_instance_profile = var.iam_instance_profile_name

  tags = {
    Name = var.instance_name
  }

  lifecycle {
    prevent_destroy       = true
    ignore_changes        = [tags]
    create_before_destroy = true
  }
}
