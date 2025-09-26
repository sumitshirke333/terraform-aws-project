module "vpc" {
  source     = "./modules/vpc"
  vpc_cidr   = var.vpc_cidr
  project    = var.project_name
}

module "subnets" {
  source        = "./modules/subnet"
  vpc_id        = module.vpc.vpc_id
  public_cidrs  = var.public_subnets
  private_cidrs = var.private_subnets
  db_cidrs      = var.db_subnets
  azs           = var.azs
  project       = var.project_name
}

module "security_groups" {
  source  = "./modules/security-groups"
  vpc_id  = module.vpc.vpc_id
  project = var.project_name
}

module "rds" {
  source        = "./modules/rds"
  vpc_id        = module.vpc.vpc_id
  db_subnets    = module.subnets.db_subnet_ids
  sg_id         = module.security_groups.db_sg
  db_username   = var.db_username
  db_password   = var.db_password
  project       = var.project_name
}
