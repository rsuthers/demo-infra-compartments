locals {
  #########################################
  # Top-level compartments
  #########################################
  top_level_compartments = {
    management   = "Management"
    network      = "Network"
    security     = "Security"
    environments = "Environments"
  }

  #########################################
  # Environment compartments
  #########################################
  environments = {
    production = "Production"
    uat        = "UAT"
    non_prod   = "Non-Prod"
    sandpit    = "Sandpit"
  }

  #########################################
  # Environment child compartments
  #########################################
  environment_children = {
    network     = "Network"
    application = "Application"
    database    = "Database"
    storage     = "Storage"
    integration = "Integration"
  }
}

#########################################
# Top-level compartments
#########################################
module "top_level" {
  source = "../../modules/compartments"

  for_each = local.top_level_compartments

  name        = each.value
  description = "${each.value} compartment"
  parent_id   = var.root_compartment_ocid

  enable_delete = false
  tags          = var.default_tags
}

#########################################
# Environment compartments
#########################################
module "environment" {
  source = "../../modules/compartments"

  for_each = local.environments

  name        = each.value
  description = "${each.value} environment compartment"

  parent_id = module.top_level["environments"].id

  enable_delete = false
  tags          = var.default_tags
}

#########################################
# Flatten env + child structure
#########################################
locals {
  env_children_map = {
    for item in flatten([
      for env_key, env_name in local.environments : [
        for child_key, child_name in local.environment_children : {
          key        = "${env_key}_${child_key}"
          env_key    = env_key
          env_name   = env_name
          child_name = child_name
        }
      ]
    ]) : item.key => item
  }
}

#########################################
# Environment child compartments
#########################################
module "environment_children" {
  source = "../../modules/compartments"

  for_each = local.env_children_map

  # SAFE OPTION (try this)
  name = "${each.value.env_name}-${each.value.child_name}"

  description = "${each.value.child_name} compartment under ${each.value.env_name}"

  parent_id = module.environment[each.value.env_key].id

  enable_delete = false
  tags          = var.default_tags
}