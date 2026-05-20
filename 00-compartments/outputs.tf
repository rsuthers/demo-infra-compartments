#########################################
# Top-level compartments
#########################################
output "top_level_compartments" {
  value = {
    for k, v in module.top_level :
    k => v.id
  }
}

#########################################
# Environment compartments
#########################################
output "environment_compartments" {
  value = {
    for k, v in module.environment :
    k => v.id
  }
}

#########################################
# Environment child compartments
#########################################
output "environment_child_compartments" {
  value = {
    for k, v in module.environment_children :
    k => v.id
  }
}