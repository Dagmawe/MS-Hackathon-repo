module "projects_service_project_factory" {
  source                         = "../modules/project-factory"
  project_name                   = "internal-transit-test1"
  project_id                     = "internal-transit-test1"
  folder_id                      = "105614366661"
  billing_account                = "014CD6-C5F571-D1FFA4"
  auto_create_network            = false
  enable_shared_vpc_host_project = false
  #   enable_shared_vpc_service_project = each.value.enable_shared_vpc_service_project
  #   shared_vpc                        = each.value.shared_vpc
}
