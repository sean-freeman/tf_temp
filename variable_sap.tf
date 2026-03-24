
variable "sap_system_hana_db_instance_nr" {
  description = "Ansible - SAP HANA install: Instance Number (e.g. 90)"
  default     = "90"
  validation {
    error_message = "Cannot use Instance Number 43 (HA port number) or 89 (Windows Remote Desktop Services)."
    condition = !can(regex("(43|89)", var.sap_system_hana_db_instance_nr))
  }
}

variable "sap_system_nwas_abap_ascs_instance_nr" {
  description = "Ansible - SAP NetWeaver AS (ABAP) - ABAP Central Services (ASCS) instance number"
  default = "00"
  validation {
    error_message = "Cannot use Instance Number 43 (HA port number) or 89 (Windows Remote Desktop Services)."
    condition = !can(regex("(43|89)", var.sap_system_nwas_abap_ascs_instance_nr))
  }
}

variable "sap_system_nwas_abap_pas_instance_nr" {
  description = "Ansible - SAP NetWeaver AS (ABAP) - Primary Application Server instance number"
  default = "01"
  validation {
    error_message = "Cannot use Instance Number 43 (HA port number) or 89 (Windows Remote Desktop Services)."
    condition = !can(regex("(43|89)", var.sap_system_nwas_abap_pas_instance_nr))
  }
}

variable "sap_system_nwas_abap_aas_instance_nr" {
  description = "Ansible - SAP NetWeaver AS (ABAP) - Additional Application Server instance number"
  default = "11"
  validation {
    error_message = "Cannot use Instance Number 43 (HA port number) or 89 (Windows Remote Desktop Services)."
    condition = !can(regex("(43|89)", var.sap_system_nwas_abap_aas_instance_nr))
  }
}

variable "sap_system_nwas_java_scs_instance_nr" {
  description = "Ansible - SAP NetWeaver AS (JAVA) - JAVA Central Services (SCS) instance number"
  default = "20"
  validation {
    error_message = "Cannot use Instance Number 43 (HA port number) or 89 (Windows Remote Desktop Services)."
    condition = !can(regex("(43|89)", var.sap_system_nwas_java_scs_instance_nr))
  }
}

variable "sap_system_nwas_java_ci_instance_nr" {
  description = "Ansible - SAP NetWeaver AS (JAVA) - JAVA Central Instance instance number"
  default = "21"
  validation {
    error_message = "Cannot use Instance Number 43 (HA port number) or 89 (Windows Remote Desktop Services)."
    condition = !can(regex("(43|89)", var.sap_system_nwas_java_ci_instance_nr))
  }
}
