locals {
  ecr_registry = "${data.aws_caller_identity.current.account_id}.dkr.ecr.${var.aws_region}.amazonaws.com"

  backend_image  = "${local.ecr_registry}/ai-knowledge-backend:${var.image_tag}"
  frontend_image = "${local.ecr_registry}/ai-knowledge-frontend:${var.image_tag}"
}

module "vpc" {
  source = "./modules/vpc"
}

module "security_groups" {
  source = "./modules/security_groups"

  vpc_id = module.vpc.vpc_id
}

module "ecr" {
  source = "./modules/ecr"
}

module "alb" {
  source = "./modules/alb"

  alb_security_group_id = module.security_groups.alb_security_group_id
  public_subnet_ids     = module.vpc.public_subnet_ids
  vpc_id                = module.vpc.vpc_id
}

module "asg" {
  source = "./modules/asg"

  ami_id                = data.aws_ami.ubuntu.id
  app_security_group_id = module.security_groups.app_security_group_id

  aws_region     = var.aws_region
  aws_account_id = data.aws_caller_identity.current.account_id

  backend_image  = local.backend_image
  frontend_image = local.frontend_image

  subnet_ids                = module.vpc.public_subnet_ids
  iam_instance_profile_name = aws_iam_instance_profile.hyderabad_ec2.name

  frontend_target_group_arn = module.alb.frontend_target_group_arn
  backend_target_group_arn  = module.alb.backend_target_group_arn
}