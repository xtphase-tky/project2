provider "aws" {
  region = var.region
}

module "vpc" {
  source = "./modules/vpc"
}

module "security" {
  source = "./modules/security"
  vpc_id = module.vpc.vpc_id
}

module "iam" {
  source = "./modules/iam"
}

module "secrets" {
  source = "./modules/secrets"
}

module "compute" {
  source            = "./modules/compute"
  vpc_id            = module.vpc.vpc_id
  private_subnets   = module.vpc.private_subnets
  ec2_sg_id         = module.security.ec2_sg_id
  iam_role_arn      = module.iam.ec2_role_arn
  db_secret_arn     = module.secrets.db_secret_arn
}

module "rds" {
  source          = "./modules/rds"
  vpc_id          = module.vpc.vpc_id
  private_subnets = module.vpc.private_subnets
  rds_sg_id       = module.security.rds_sg_id
  db_password     = module.secrets.db_password
}

module "monitoring" {
  source = "./modules/monitoring"
}
