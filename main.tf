
module "run_account_init_module" {

  source = "./modules/msazure_vm/account_init"

  module_var_az_resource_group_name           = local.resource_group_create_boolean ? 0 : var.az_resource_group_name
  module_var_az_resource_group_create_boolean = local.resource_group_create_boolean

  module_var_resource_prefix = var.resource_prefix

  module_var_az_location_region               = var.az_location_region
  module_var_az_location_availability_zone_no = var.az_location_availability_zone_no

  module_var_az_vnet_name                = local.az_vnet_name_create_boolean ? 0 : var.az_vnet_name
  module_var_az_vnet_name_create_boolean = local.az_vnet_name_create_boolean

  module_var_az_vnet_subnet_name                = local.az_vnet_subnet_name_create_boolean ? 0 : var.az_vnet_subnet_name
  module_var_az_vnet_subnet_name_create_boolean = local.az_vnet_subnet_name_create_boolean

}


module "run_account_bootstrap_module" {

  depends_on = [
    module.run_account_init_module
  ]

  source = "./modules/msazure_vm/account_bootstrap"

  module_var_az_resource_group_name = module.run_account_init_module.output_resource_group_name
  module_var_resource_prefix        = var.resource_prefix

  module_var_az_location_region               = var.az_location_region
  module_var_az_location_availability_zone_no = var.az_location_availability_zone_no

  module_var_az_vnet_id           = module.run_account_init_module.output_vnet_id
  module_var_az_vnet_subnet_range = module.run_account_init_module.output_vnet_subnet_range
  module_var_az_vnet_subnet_id    = module.run_account_init_module.output_vnet_subnet_id

  module_var_dns_root_domain_name = var.dns_root_domain
}


module "run_bastion_inject_module" {

  depends_on = [
    module.run_account_init_module,
    module.run_account_bootstrap_module
  ]

  source = "./modules/msazure_vm/bastion_inject"

  module_var_az_resource_group_name = module.run_account_init_module.output_resource_group_name
  module_var_resource_prefix        = var.resource_prefix

  module_var_az_location_region               = var.az_location_region
  module_var_az_location_availability_zone_no = var.az_location_availability_zone_no

  module_var_az_vnet_name         = module.run_account_init_module.output_vnet_name
  module_var_az_vnet_subnet_range = module.run_account_init_module.output_vnet_subnet_range

  module_var_bastion_user            = var.bastion_user
  module_var_bastion_ssh_port        = var.bastion_ssh_port
  module_var_bastion_ssh_key_id      = module.run_account_bootstrap_module.output_bastion_ssh_key_id
  module_var_bastion_public_ssh_key  = module.run_account_bootstrap_module.output_bastion_public_ssh_key
  module_var_bastion_private_ssh_key = module.run_account_bootstrap_module.output_bastion_private_ssh_key

  module_var_bastion_os_image = var.map_os_image_regex[var.bastion_os_image]

  # Enable on first boot only, not in subsequent executions
  module_var_bastion_grd_rdp_enable        = true
  module_var_bastion_grd_rdp_user          = "rdpuser"
  module_var_bastion_grd_rdp_user_password = "rdppwd"
  module_var_bastion_grd_rdp_port          = 50333

}


module "run_host_network_access_sap_module" {

  depends_on = [
    module.run_account_init_module,
    module.run_account_bootstrap_module,
    module.run_bastion_inject_module
  ]

  source = "./modules/msazure_vm/host_network_access_sap"

  module_var_az_resource_group_name = module.run_account_init_module.output_resource_group_name

  module_var_az_vnet_subnet_range = module.run_account_init_module.output_vnet_subnet_range

  module_var_host_security_group_name = module.run_account_bootstrap_module.output_host_security_group_name

  module_var_sap_hana_instance_no           = var.sap_system_hana_db_instance_nr
  module_var_sap_nwas_abap_ascs_instance_no = var.sap_system_nwas_abap_ascs_instance_nr
  module_var_sap_nwas_abap_pas_instance_no  = var.sap_system_nwas_abap_pas_instance_nr
  module_var_sap_nwas_java_ci_instance_no   = var.sap_system_nwas_java_ci_instance_nr

}


module "run_host_network_access_sap_public_via_proxy_module" {

  depends_on = [
    module.run_account_init_module,
    module.run_account_bootstrap_module,
    module.run_bastion_inject_module
  ]

  source = "./modules/msazure_vm/host_network_access_sap_public_via_proxy"

  module_var_az_resource_group_name = module.run_account_init_module.output_resource_group_name

  module_var_az_vnet_subnet_range         = module.run_account_init_module.output_vnet_subnet_range
  module_var_az_vnet_bastion_subnet_range = module.run_bastion_inject_module.output_vnet_bastion_subnet_range

  module_var_host_security_group_name               = module.run_account_bootstrap_module.output_host_security_group_name
  module_var_bastion_security_group_name            = module.run_bastion_inject_module.output_bastion_security_group_name
  module_var_bastion_connection_security_group_name = module.run_bastion_inject_module.output_bastion_connection_security_group_name

  module_var_sap_hana_instance_no          = var.sap_system_hana_db_instance_nr
  module_var_sap_nwas_abap_pas_instance_no = var.sap_system_nwas_abap_pas_instance_nr
  module_var_sap_nwas_java_ci_instance_no  = var.sap_system_nwas_java_ci_instance_nr

}


module "run_host_nfs_module" {

  depends_on = [
    module.run_account_init_module,
    module.run_account_bootstrap_module,
    module.run_bastion_inject_module
  ]

  #  source = "./modules/msazure_vm/host_provision"
  source = "./modules/msazure_vm/host_nfs"

  count = 1

  module_var_az_resource_group_name = module.run_account_init_module.output_resource_group_name
  module_var_resource_prefix        = var.resource_prefix

  module_var_az_location_region               = var.az_location_region
  module_var_az_location_availability_zone_no = var.az_location_availability_zone_no

  module_var_az_vnet_subnet_range = module.run_account_init_module.output_vnet_subnet_range
  module_var_az_vnet_subnet_id    = module.run_account_init_module.output_vnet_subnet_id

  module_var_host_security_group_name = module.run_account_bootstrap_module.output_host_security_group_name
  module_var_dns_zone_name            = module.run_account_bootstrap_module.output_dns_zone_name
}

