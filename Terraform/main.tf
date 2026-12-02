locals {
  ecr_registry = "${data.aws_caller_identity.current.account_id}.dkr.ecr.${var.aws_region}.amazonaws.com"

  backend_image  = "${local.ecr_registry}/ai-knowledge-backend:${var.image_tag}"
  frontend_image = "${local.ecr_registry}/ai-knowledge-frontend:${var.image_tag}"
}

module "ec2" {
  source = "./modules/ec2"

  ami_id                = var.ami_id
  instance_type         = var.instance_type
  instance_name         = "Terraform-Learning-EC2"
  app_security_group_id = module.security_groups.app_security_group_id
  subnet_id             = var.old_public_subnet_ids[0]
}

module "ec2_second" {
  source = "./modules/ec2_second"

  app_security_group_id = module.security_groups.app_security_group_id
  subnet_id             = var.old_public_subnet_ids[1]
}

module "vpc" {
  source = "./modules/vpc"
}

module "security_groups" {
  source = "./modules/security_groups"

  vpc_id = var.old_vpc_id
}

module "ecr" {
  source = "./modules/ecr"
}

module "alb" {
  source = "./modules/alb"

  alb_security_group_id = module.security_groups.alb_security_group_id

  public_subnet_ids = var.old_public_subnet_ids

  vpc_id = var.old_vpc_id

  frontend_instance_ids = [
    module.ec2.instance_id,
    module.ec2_second.instance_id
  ]

  backend_instance_ids = [
    module.ec2.instance_id,
    module.ec2_second.instance_id
  ]
}

module "asg" {
  source = "./modules/asg"

  ami_id                = var.ami_id
  app_security_group_id = module.security_groups.app_security_group_id

  aws_region     = var.aws_region
  aws_account_id = data.aws_caller_identity.current.account_id

  backend_image  = local.backend_image
  frontend_image = local.frontend_image

  subnet_ids = var.old_public_subnet_ids

  frontend_target_group_arn = module.alb.frontend_target_group_arn
  backend_target_group_arn  = module.alb.backend_target_group_arn
}
