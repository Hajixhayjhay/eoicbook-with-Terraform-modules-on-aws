# ----------------------------
# Network Module
# ----------------------------
module "network" {
  source             = "./modules/network"
  project_name       = var.project_name
  environment        = terraform.workspace
  vpc_cidr           = var.vpc_cidr
  public_subnet_cidr = var.public_subnet_cidr
  db_subnet_cidr_1   = var.db_subnet_cidr_1
  db_subnet_cidr_2   = var.db_subnet_cidr_2
  allowed_cidr       = var.allowed_cidr

}

# ----------------------------
# Database Module (RDS with Secrets Manager)
# ----------------------------
# Database Module (RDS)
# ----------------------------
module "database" {
  source               = "./modules/database"
  project_name         = var.project_name
  environment          = terraform.workspace
  db_instance_class    = var.db_instance_class

  # Use the two private subnets from the network module
  private_subnet_ids   = module.network.db_subnet_ids

  # DB security group
  db_security_group_id = module.network.db_sg_id

  # Public security group (needed if EC2 needs access to DB)
  

  # Secrets Manager secret name
  db_secret_name       = var.db_secret_name
}


# ----------------------------
# Compute Module (EC2)
# ----------------------------
# ----------------------------
# Compute Module (EC2)
# ----------------------------
module "compute" {
  source        = "./modules/compute"
  project_name  = var.project_name
  environment   = terraform.workspace
  ami_id        = var.ami_id
  instance_type = var.instance_type
  subnet_id     = module.network.public_subnet_id
  sg_ids        = [module.network.public_sg_id]
  key_name      = var.key_name

  # NEW required variables
  region         = var.region
  db_secret_name = var.db_secret_name
}
