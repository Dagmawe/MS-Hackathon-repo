data "google_folders" "level1" {
  parent_id = "folders/${var.root_folder_id}"
}

data "google_projects" "projects_per_folder" {
  for_each = toset(local.all_folder_ids)
  filter   = "parent.id:${each.value} lifecycleState:ACTIVE"
}

data "terraform_remote_state" "previous" {
  backend = "gcs"
  config = {
    bucket = "dltest-tf-state"
    prefix = "terraform/state"
  }
}

locals {
  all_folder_ids = distinct(
    concat(
      [var.root_folder_id],
      [
        for f in data.google_folders.level1.folders :
        replace(f.name, "folders/", "")
        if !contains(var.exclude_folder_ids, replace(f.name, "folders/", ""))
      ]
    )
  )

  trusted_projects = flatten([
    for folder_data in data.google_projects.projects_per_folder :
    [for proj in folder_data.projects : proj.project_id] if length(folder_data.projects) > 0
  ])

  previous_group = try(data.terraform_remote_state.previous.outputs.current_trusted_projects, [])

  new_projects = setsubtract(toset(local.trusted_projects), toset(local.previous_group))
  size_diff    = length(local.trusted_projects) - length(local.previous_group)
  validate     = (local.size_diff == 0 || local.size_diff == 1) ? true : false
}

output "validate" {
  value = local.validate ? "SUCESSFULLY ADDED ONE PROJECT" : "FAILED: MORE THAN ONE PROJECT ADDED OR REMOVED"
}

output "previous_trusted_projects" {
  value = local.previous_group
}

output "added_projects" {
  value = local.new_projects
}

output "current_trusted_projects" {
  value = local.trusted_projects
}


module "non-prod_ncc_hub_spoke" {
  source           = "../modules/ncc"
  for_each         = local.validate ? { for ncc in var.ncc_hub_spoke : ncc.project_id => ncc } : {}
  project_id       = each.value.project_id
  ncc_hub_name     = each.value.ncc_hub_name
  vpc_spokes       = each.value.vpc_spokes
  hybrid_spokes    = try(each.value.hybrid_spokes, {})
  trusted_projects = local.trusted_projects
  depends_on       = [module.projects_service_project_factory, module.non-prod-network, module.subnets]
}
