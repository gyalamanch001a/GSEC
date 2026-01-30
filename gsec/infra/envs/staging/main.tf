
module "storage" { source = "../../modules/storage" project_name="gsec" environment="staging" }
module "auth" { source = "../../modules/auth" project_name="gsec" environment="staging" }
module "api" { source = "../../modules/api" project_name="gsec" environment="staging" vault_bucket = module.storage.vault_bucket }
