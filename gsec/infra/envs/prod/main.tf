
module "storage" { source = "../../modules/storage" project_name="gsec" environment="prod" }
module "auth" { source = "../../modules/auth" project_name="gsec" environment="prod" }
module "api" { source = "../../modules/api" project_name="gsec" environment="prod" vault_bucket = module.storage.vault_bucket }
